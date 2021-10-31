From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `openvino` will fail the build with gcc-11: error: 'tmp' is used uninitialized
Date: Sun, 31 Oct 2021 10:34:26 +0000
Message-ID: <143972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143972
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` improved slightly detection of uninitialzed variables:
```
$ nix-build -E 'with import <nixpkgs> {}; openvino.override { stdenv = gcc11Stdenv; }'
...
/build/source/ngraph/core/src/type/bfloat16.cpp: In member function 'ngraph::bfloat16::operator float() const':
/build/source/ngraph/core/src/type/bfloat16.cpp:81:13: error: 'tmp' is used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wuninitialized-Werror=uninitialized8;;]
   81 |     return *f;
      |             ^
/build/source/ngraph/core/src/type/bfloat16.cpp:79:14: note: 'tmp' declared here
   79 |     uint32_t tmp = (static_cast<uint32_t>(m_value) << 16);
      |              ^~~
```
### Notify maintainers

@tfmoraes

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: openvino
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143972
