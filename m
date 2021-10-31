From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `doctest` will fail the build with gcc-11: error: variable 'bla2' set but not used
Date: Sun, 31 Oct 2021 09:46:14 +0000
Message-ID: <143965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143965
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` improved unused variable detection. Blanket `-Werror` tripped over it:
```
$ nix-build -E 'with import <nixpkgs> {}; doctest.override { stdenv = gcc11Stdenv; }'
...
[ 43%] Building CXX object examples/all_features/CMakeFiles/disabled.dir/namespace4.cpp.o
/build/source/examples/all_features/stringification.cpp: In function 'void _DOCTEST_ANON_FUNC_20()':
/build/source/examples/all_features/stringification.cpp:106:26: error: variable 'bla2' set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-but-set-variable-Werror=unused-but-set-variable8;;]
  106 |     MyTypeInherited<int> bla2;
      |                          ^~~~
```
### Notify maintainers

@davidtwco

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: doctest
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143965
