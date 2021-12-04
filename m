From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 12:24:22 +0000
Message-ID: <148535.c986019064@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-986019064
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah, why was I convinced that if bcc and pahole worked bpftrace also would... bpftrace fails to build with libbpf 0.6.0:
```
[ 57%] Building CXX object src/ast/CMakeFiles/ast.dir/async_event_types.cpp.o
In file included from /build/source/src/btf.cpp:23:
/build/source/src/btf.cpp: In member function 'std::string bpftrace::BTF::c_def(const std::unordered_set<std::__cxx11::basic_string<char> >&) const':
/build/source/src/btf.cpp:228:10: error: 'typeof' was not declared in this scope; did you mean 'type_of'?
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^~~~~~~~~~~~~
/build/source/src/btf.cpp:228:10: error: expected primary-expression before ')' token
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^~~~~~~~~~~~~
/build/source/src/btf.cpp:228:10: error: '__builtin_types_compatible_p' was not declared in this scope
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^~~~~~~~~~~~~
/build/source/src/btf.cpp:228:10: error: expression list treated as compound expression in functional cast [-fpermissive]
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^~~~~~~~~~~~~
/build/source/src/btf.cpp:228:10: error: expected primary-expression before 'void'
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^~~~~~~~~~~~~
/build/source/src/btf.cpp:228:10: error: invalid conversion from 'void*' to 'const btf*' [-fpermissive]
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^
      |          |
      |          void*
/nix/store/0f1qz331r4wb03xjs2jcsbnw9xsdn2qk-libbpf-0.6.0/include/bpf/btf.h:289:72: note:   initializing argument 1 of 'btf_dump* btf_dump__new_deprecated(const btf*, const btf_ext*, const btf_dump_opts*, btf_dump_printf_fn_t)'
  289 | LIBBPF_API struct btf_dump *btf_dump__new_deprecated(const struct btf *btf,
      |                                                      ~~~~~~~~~~~~~~~~~~^~~
/build/source/src/btf.cpp:228:10: error: invalid conversion from 'void*' to 'const btf_ext*' [-fpermissive]
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^
      |          |
      |          void*
/nix/store/0f1qz331r4wb03xjs2jcsbnw9xsdn2qk-libbpf-0.6.0/include/bpf/btf.h:290:34: note:   initializing argument 2 of 'btf_dump* btf_dump__new_deprecated(const btf*, const btf_ext*, const btf_dump_opts*, btf_dump_printf_fn_t)'
  290 |            const struct btf_ext *btf_ext,
      |            ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/src/btf.cpp:228:10: error: invalid conversion from 'void*' to 'const btf_dump_opts*' [-fpermissive]
  228 |   dump = btf_dump__new(btf, nullptr, &opts, dump_printf);
      |          ^
      |          |
      |          void*
/nix/store/0f1qz331r4wb03xjs2jcsbnw9xsdn2qk-libbpf-0.6.0/include/bpf/btf.h:291:40: note:   initializing argument 3 of 'btf_dump* btf_dump__new_deprecated(const btf*, const btf_ext*, const btf_dump_opts*, btf_dump_printf_fn_t)'
  291 |            const struct btf_dump_opts *opts,
      |            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
```
libbpf uses typeof to chose between two versions of btf_dump__new and apparently that's not valid for c++ code, I'll work around it in bpftrace for now...
