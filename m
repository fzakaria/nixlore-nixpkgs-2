From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.7.3 -> 3.8.0
Date: Sun, 28 Jun 2020 00:11:18 +0000
Message-ID: <90637.c650652973@nixpkgs.nixlore.dev>
In-Reply-To: <90637@nixpkgs.nixlore.dev>
References: <90637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90637#issuecomment-650652973
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog says:

> All changes are backward-compatible.

But `nixUnstable` fails with error:
```
src/libexpr/json-to-value.cc: In function 'void nix::parseJSON(nix::EvalState&, const string&, nix::Value&)':
src/libexpr/json-to-value.cc:154:13: error: cannot declare variable 'parser' to be of abstract type 'nix::JSONSax'
  154 |     JSONSax parser(state, v);
      |             ^~~~~~
src/libexpr/json-to-value.cc:12:7: note:   because the following virtual functions are pure within 'nix::JSONSax':
   12 | class JSONSax : nlohmann::json_sax<json> {
      |       ^~~~~~~
```
Click to expand
```
src/libexpr/json-to-value.cc: In function 'void nix::parseJSON(nix::EvalState&, const string&, nix::Value&)':
src/libexpr/json-to-value.cc:154:13: error: cannot declare variable 'parser' to be of abstract type 'nix::JSONSax'
  154 |     JSONSax parser(state, v);
      |             ^~~~~~
src/libexpr/json-to-value.cc:12:7: note:   because the following virtual functions are pure within 'nix::JSONSax':
   12 | class JSONSax : nlohmann::json_sax<json> {
      |       ^~~~~~~
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:18,
                 from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/json_sax.hpp:81:18: note:         'bool nlohmann::json_sax<BasicJsonType>::binary(nlohmann::json_sax<BasicJsonType>::binary_t&) [with BasicJsonType = nlohmann::basic_json<>; nlohmann::json_sax<BasicJsonType>::binary_t = nlohmann::byte_container_with_subtype<std::vector<unsigned char> >]'
   81 |     virtual bool binary(binary_t& val) = 0;
      |                  ^~~~~~
  CXX    src/libexpr/function-trace.o
  CXX    src/libstore/build.o
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp: In instantiation of 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::parse_cbor_internal(bool) [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax]':
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:100:26:   required from 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::sax_parse(nlohmann::detail::input_format_t, nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::json_sax_t*, bool) [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax; nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::json_sax_t = nix::JSONSax]'
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:6744:16:   required from 'static bool nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::sax_parse(InputType&&, SAX*, nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::input_format_t, bool) [with InputType = const std::__cxx11::basic_string<char>&; SAX = nix::JSONSax; ObjectType = std::map; ArrayType = std::vector; StringType = std::__cxx11::basic_string<char>; BooleanType = bool; NumberIntegerType = long int; NumberUnsignedType = long unsigned int; NumberFloatType = double; AllocatorType = std::allocator; JSONSerializer = nlohmann::adl_serializer; BinaryType = std::vector<unsigned char>; nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::input_format_t = nlohmann::detail::input_format_t]'
src/libexpr/json-to-value.cc:155:43:   required from here
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:538:43: error: 'bool nlohmann::json_sax<BasicJsonType>::binary(nlohmann::json_sax<BasicJsonType>::binary_t&) [with BasicJsonType = nlohmann::basic_json<>; nlohmann::json_sax<BasicJsonType>::binary_t = nlohmann::byte_container_with_subtype<std::vector<unsigned char> >]' is inaccessible within this context
  538 |                 return get_cbor_binary(b) and sax->binary(b);
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:18,
                 from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/json_sax.hpp:81:18: note: declared here
   81 |     virtual bool binary(binary_t& val) = 0;
      |                  ^~~~~~
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:538:43: error: 'nlohmann::json_sax<nlohmann::basic_json<> >' is not an accessible base of 'nlohmann::detail::binary_reader<nlohmann::basic_json<>, nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >, nix::JSONSax>::json_sax_t' {aka 'nix::JSONSax'}
  538 |                 return get_cbor_binary(b) and sax->binary(b);
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp: In instantiation of 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::parse_msgpack_internal() [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax]':
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:104:26:   required from 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::sax_parse(nlohmann::detail::input_format_t, nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::json_sax_t*, bool) [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax; nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::json_sax_t = nix::JSONSax]'
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:6744:16:   required from 'static bool nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::sax_parse(InputType&&, SAX*, nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::input_format_t, bool) [with InputType = const std::__cxx11::basic_string<char>&; SAX = nix::JSONSax; ObjectType = std::map; ArrayType = std::vector; StringType = std::__cxx11::basic_string<char>; BooleanType = bool; NumberIntegerType = long int; NumberUnsignedType = long unsigned int; NumberFloatType = double; AllocatorType = std::allocator; JSONSerializer = nlohmann::adl_serializer; BinaryType = std::vector<unsigned char>; nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::input_format_t = nlohmann::detail::input_format_t]'
src/libexpr/json-to-value.cc:155:43:   required from here
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:1288:46: error: 'bool nlohmann::json_sax<BasicJsonType>::binary(nlohmann::json_sax<BasicJsonType>::binary_t&) [with BasicJsonType = nlohmann::basic_json<>; nlohmann::json_sax<BasicJsonType>::binary_t = nlohmann::byte_container_with_subtype<std::vector<unsigned char> >]' is inaccessible within this context
 1288 |                 return get_msgpack_binary(b) and sax->binary(b);
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:18,
                 from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/json_sax.hpp:81:18: note: declared here
   81 |     virtual bool binary(binary_t& val) = 0;
      |                  ^~~~~~
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:1288:46: error: 'nlohmann::json_sax<nlohmann::basic_json<> >' is not an accessible base of 'nlohmann::detail::binary_reader<nlohmann::basic_json<>, nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >, nix::JSONSax>::json_sax_t' {aka 'nix::JSONSax'}
 1288 |                 return get_msgpack_binary(b) and sax->binary(b);
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp: In instantiation of 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::parse_bson_element_internal(nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::char_int_type, std::size_t) [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax; nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::char_int_type = int; std::size_t = long unsigned int]':
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:350:17:   required from 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::parse_bson_element_list(bool) [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax]'
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:156:13:   required from 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::parse_bson_internal() [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax]'
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:96:26:   required from 'bool nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::sax_parse(nlohmann::detail::input_format_t, nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::json_sax_t*, bool) [with BasicJsonType = nlohmann::basic_json<>; InputAdapterType = nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >; SAX = nix::JSONSax; nlohmann::detail::binary_reader<BasicJsonType, InputAdapterType, SAX>::json_sax_t = nix::JSONSax]'
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:6744:16:   required from 'static bool nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::sax_parse(InputType&&, SAX*, nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::input_format_t, bool) [with InputType = const std::__cxx11::basic_string<char>&; SAX = nix::JSONSax; ObjectType = std::map; ArrayType = std::vector; StringType = std::__cxx11::basic_string<char>; BooleanType = bool; NumberIntegerType = long int; NumberUnsignedType = long unsigned int; NumberFloatType = double; AllocatorType = std::allocator; JSONSerializer = nlohmann::adl_serializer; BinaryType = std::vector<unsigned char>; nlohmann::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType>::input_format_t = nlohmann::detail::input_format_t]'
src/libexpr/json-to-value.cc:155:43:   required from here
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:282:114: error: 'bool nlohmann::json_sax<BasicJsonType>::binary(nlohmann::json_sax<BasicJsonType>::binary_t&) [with BasicJsonType = nlohmann::basic_json<>; nlohmann::json_sax<BasicJsonType>::binary_t = nlohmann::byte_container_with_subtype<std::vector<unsigned char> >]' is inaccessible within this context
  282 |                 return get_number<std::int32_t, true>(input_format_t::bson, len) and get_bson_binary(len, value) and sax->binary(value);
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:18,
                 from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/json_sax.hpp:81:18: note: declared here
   81 |     virtual bool binary(binary_t& val) = 0;
      |                  ^~~~~~
In file included from /nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/json.hpp:56,
                 from src/libexpr/json-to-value.cc:4:
/nix/store/7nrhwdg3pmwh3886zzckk10kwrfh1ndh-nlohmann_json-3.8.0/include/nlohmann/detail/input/binary_reader.hpp:282:114: error: 'nlohmann::json_sax<nlohmann::basic_json<> >' is not an accessible base of 'nlohmann::detail::binary_reader<nlohmann::basic_json<>, nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> > >, nix::JSONSax>::json_sax_t' {aka 'nix::JSONSax'}
  282 |                 return get_number<std::int32_t, true>(input_format_t::bson, len) and get_bson_binary(len, value) and sax->binary(value);
  CXX    src/nix/sigs.o
  CXX    src/libexpr/eval.o
make: *** [mk/patterns.mk:3: src/libexpr/json-to-value.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/4spy4b4hv8lf0plzxmbd9aiy9m8iqxfi-nix-2.4pre7534_b92f58f6.drv' failed with exit code 2
```
CC @edolstra
