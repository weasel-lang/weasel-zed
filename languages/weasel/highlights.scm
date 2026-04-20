; ── Weasel / CCX ────────────────────────────────────────────────────────────

; Functions (C++ / qualified)
(call_expression
  function: (qualified_identifier
    name: (identifier) @function))

(template_function
  name: (identifier) @function)

(template_method
  name: (field_identifier) @function)

(function_declarator
  declarator: (qualified_identifier
    name: (identifier) @function))

(function_declarator
  declarator: (field_identifier) @function)

; Types
((namespace_identifier) @type
 (#match? @type "^[A-Z]"))

(auto) @type

; Built-ins / constants
(this) @variable.builtin
(null "nullptr" @constant)

; Modules
(module_name
  (identifier) @module)

; CCX component syntax
(component_declaration "component" @keyword.function)
(component_declaration name: (identifier) @function)

(ccx_opening_element name: (ccx_tag_name) @tag)
(ccx_closing_element name: (ccx_tag_name) @tag)
(ccx_self_closing_element name: (ccx_tag_name) @tag)

(ccx_attribute name: (ccx_attribute_name) @attribute)

(ccx_text) @string.special

; Raw strings
(raw_string_literal) @string

; C++ keywords
[
  "catch"
  "class"
  "co_await"
  "co_return"
  "co_yield"
  "constexpr"
  "constinit"
  "consteval"
  "delete"
  "explicit"
  "final"
  "friend"
  "mutable"
  "namespace"
  "noexcept"
  "new"
  "override"
  "private"
  "protected"
  "public"
  "template"
  "throw"
  "try"
  "typename"
  "using"
  "concept"
  "requires"
  "virtual"
  "import"
  "export"
  "module"
] @keyword

; ── C base layer ─────────────────────────────────────────────────────────────

; Functions
(call_expression
  function: (identifier) @function)
(call_expression
  function: (field_expression
    field: (field_identifier) @function))
(function_declarator
  declarator: (identifier) @function)
(preproc_function_def
  name: (identifier) @function.special)

; Types
(type_identifier) @type
(primitive_type) @type
(sized_type_specifier) @type

; Constants
(null) @constant
(number_literal) @number
(char_literal) @number

((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]*$"))

; Strings
(string_literal) @string
(system_lib_string) @string

; Properties / labels
(field_identifier) @property
(statement_identifier) @label

; Keywords
"break" @keyword
"case" @keyword
"const" @keyword
"continue" @keyword
"default" @keyword
"do" @keyword
"else" @keyword
"enum" @keyword
"extern" @keyword
"for" @keyword
"if" @keyword
"inline" @keyword
"return" @keyword
"sizeof" @keyword
"static" @keyword
"struct" @keyword
"switch" @keyword
"typedef" @keyword
"union" @keyword
"volatile" @keyword
"while" @keyword

"#define" @keyword
"#elif" @keyword
"#else" @keyword
"#endif" @keyword
"#if" @keyword
"#ifdef" @keyword
"#ifndef" @keyword
"#include" @keyword
(preproc_directive) @keyword

; Operators
"--" @operator
"-" @operator
"-=" @operator
"->" @operator
"=" @operator
"!=" @operator
"*" @operator
"&" @operator
"&&" @operator
"+" @operator
"++" @operator
"+=" @operator
"<" @operator
"==" @operator
">" @operator
"||" @operator

; Delimiters
"." @delimiter
";" @delimiter

; Comments
(comment) @comment

; Variables (fallback — must be last)
(identifier) @variable
