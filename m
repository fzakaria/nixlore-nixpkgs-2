From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `faust` will fail the build with gcc-11: error: 'numeric_limits' is not a member of 'std'
Date: Sun, 31 Oct 2021 09:06:03 +0000
Message-ID: <143958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143958
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` slightly change headers layout and exposed missing includes:
```
$ nix-build -E 'with import <nixpkgs> {}; faust.override { stdenv = gcc11Stdenv; }'
...
[  6%] Building CXX object CMakeFiles/dynamiclib.dir/build/source/compiler/generator/code_container.cpp.o
In file included from /build/source/compiler/generator/json_instructions.hh:28,
                 from /build/source/compiler/generator/code_container.hh:35,
                 from /build/source/compiler/generator/code_container.cpp:25:
/build/source/compiler/../architecture/faust/gui/JSONUI.h: In member function 'void JSONUIReal<REAL>::init(const string&, const string&, int, int, int, const string&, const string&, const string&, const string&, const std::vector<std::__cxx11::basic_string<char> >&, const std::vector<std::__cxx11::basic_string<char> >&, int, const std::map<std::__cxx11::basic_string<char>, int>&, bool)':
/build/source/compiler/../architecture/faust/gui/JSONUI.h:176:47: error: 'numeric_limits' is not a member of 'std'
  176 |                 fUI << std::setprecision(std::numeric_limits<REAL>::max_digits10);
      |                                               ^~~~~~~~~~~~~~
```
### Notify maintainers

@magnetophon @pmahoney

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: faust
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143958
