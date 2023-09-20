From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: or-tools
Date: Wed, 20 Sep 2023 07:18:11 +0000
Message-ID: <256266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256266
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `or-tools`

### Build log
```
error: builder for '/nix/store/2xbxzl34x3pa1008qap8lxnc4kk9akcq-or-tools-9.4.drv' failed with exit code 2;
       last 25 log lines:
       >                  from /build/source/ortools/lp_data/lp_parser.cc:14:
       > /build/source/ortools/graph/iterators.h:105:19: warning: 'template<class _Category, class _Tp, class _Distance, class _Pointer, class _Reference> struct std::iterator' is deprecated [-Wdeprecated-declarations]
       >   105 |     : public std::iterator<std::input_iterator_tag, IntegerType> {
       >       |                   ^~~~~~~~
       > In file included from /nix/store/n8dryz4xf7ln028j37zapgzg4j47p743-gcc-12.3.0/include/c++/12.3.0/string:45,
       >                  from /build/source/ortools/lp_data/lp_parser.h:79:
       > /nix/store/n8dryz4xf7ln028j37zapgzg4j47p743-gcc-12.3.0/include/c++/12.3.0/bits/stl_iterator_base_types.h:127:34: note: declared here
       >   127 |     struct _GLIBCXX17_DEPRECATED iterator
       >       |                                  ^~~~~~~~
       > /build/source/ortools/lp_data/lp_parser.cc: In member function 'bool operations_research::glop::{anonymous}::LPParser::ParseConstraint(operations_research::glop::{anonymous}::StringPiece)':
       > /build/source/ortools/lp_data/lp_parser.cc:190:63: error: 'using StringPiece = using StringPiece = using string_view = using string_view = class std::basic_string_view<char>' {aka 'class std::basic_string_view<char>'} has no member named 'as_string'
       >   190 |       ::operations_research::glop::ParseConstraint(constraint.as_string());
       >       |                                                               ^~~~~~~~~
       > /build/source/ortools/lp_data/lp_parser.cc: In function 'absl::lts_20210324::StatusOr<operations_research::glop::ParsedConstraint> operations_research::glop::ParseConstraint(absl::lts_20210324::string_view)':
       > /build/source/ortools/lp_data/lp_parser.cc:419:60: error: 'using StringPiece = using StringPiece = using string_view = using string_view = class std::basic_string_view<char>' {aka 'class std::basic_string_view<char>'} has no member named 'as_string'
       >   419 |           "End of input was expected, found: ", constraint.as_string()));
       >       |                                                            ^~~~~~~~~
       > make[2]: *** [ortools/lp_data/CMakeFiles/ortools_lp_data.dir/build.make:118: ortools/lp_data/CMakeFiles/ortools_lp_data.dir/lp_parser.cc.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:1553: ortools/lp_data/CMakeFiles/ortools_lp_data.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 34%] Building CXX object ortools/port/CMakeFiles/ortools_port.dir/file.cc.o
       > [ 34%] Building CXX object ortools/port/CMakeFiles/ortools_port.dir/sysinfo.cc.o
       > [ 34%] Built target ortools_port
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/2xbxzl34x3pa1008qap8lxnc4kk9akcq-or-tools-9.4.drv'.
```
### Additional context

I have tried to update to 9.7 which should fixes the issue. Unfortunately, it requires [`pybind11_protobuf`](https://github.com/pybind/pybind11_protobuf) which is not packaged yet.

### Notify maintainers

- @andersk for or-tools
- @yuriaisaka @dotlambda for pybind11

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-1-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(bernat): `"home-manager, nixpkgs-22.05pre340506.5c37ad87222"`
 - nixpkgs: `/home/bernat/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256266
