From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libreoffice: updates + updateScript + reformat
Date: Sat, 30 Sep 2023 08:17:30 +0000
Message-ID: <257853.c1741712243@nixpkgs.nixlore.dev>
In-Reply-To: <257853@nixpkgs.nixlore.dev>
References: <257853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257853#issuecomment-1741712243
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant on ofBorg. https://logs.ofborg.org/?key=nixos/nixpkgs.257853&attempt_id=32ac9f11-6a61-443b-b237-d01faf866acd
```
types.cpp: In function 'std::vector<std::pair<std::basic_string_view<char>, orcus::dump_format_t> > orcus::get_dump_format_entries()':
types.cpp:320:52: error: 'const struct mdds::chars_map_entry<orcus::dump_format_t, long unsigned int>' has no member named 'keylen'
  320 |         ret.emplace_back(std::string_view{e.key, e.keylen}, e.value);
      |                                                    ^~~~~~
types.cpp:320:58: error: no matching function for call to 'std::basic_string_view<char>::basic_string_view(<brace-enclosed initializer list>)'
  320 |         ret.emplace_back(std::string_view{e.key, e.keylen}, e.value);
      |                                                          ^
In file included from /nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/bits/basic_string.h:47,
                 from /nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string:53,
                 from ../../include/orcus/types.hpp:22,
                 from types.cpp:8:
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:139:7: note: candidate: 'constexpr std::basic_string_view<_CharT, _Traits>::basic_string_view(const _CharT*, size_type) [with _CharT = char; _Traits = std::char_traits<char>; size_type = long unsigned int]'
  139 |       basic_string_view(const _CharT* __str, size_type __len) noexcept
      |       ^~~~~~~~~~~~~~~~~
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:139:7: note:   conversion of argument 2 would be ill-formed:
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:133:7: note: candidate: 'constexpr std::basic_string_view<_CharT, _Traits>::basic_string_view(const _CharT*) [with _CharT = char; _Traits = std::char_traits<char>]'
  133 |       basic_string_view(const _CharT* __str) noexcept
      |       ^~~~~~~~~~~~~~~~~
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:133:7: note:   candidate expects 1 argument, 2 provided
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:130:17: note: candidate: 'constexpr std::basic_string_view<_CharT, _Traits>::basic_string_view(const std::basic_string_view<_CharT, _Traits>&) [with _CharT = char; _Traits = std::char_traits<char>]'
  130 |       constexpr basic_string_view(const basic_string_view&) noexcept = default;
      |                 ^~~~~~~~~~~~~~~~~
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:130:17: note:   candidate expects 1 argument, 2 provided
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:126:7: note: candidate: 'constexpr std::basic_string_view<_CharT, _Traits>::basic_string_view() [with _CharT = char; _Traits = std::char_traits<char>]'
  126 |       basic_string_view() noexcept
      |       ^~~~~~~~~~~~~~~~~
/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/include/c++/12.3.0/string_view:126:7: note:   candidate expects 0 arguments, 2 provided
```
