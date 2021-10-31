From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [invalid] Update default gcc from 10 to 11
Date: Sun, 31 Oct 2021 08:24:16 +0000
Message-ID: <143950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143950
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` is already in `nixpkgs` as a `gcc11`  and `gcc11Stdenv` attribute, but it's not enabled by default yet. `gcc-11` has a few breaking changes that require gcc porting: https://gcc.gnu.org/gcc-11/porting_to.html. Let's track and fix them explicitly:

How to test a package:
```
$ nix-build -E 'with import <nixpkgs> {}; rapidsvn.override { stdenv = gcc11Stdenv; }'
```
# Default standard is now GNU++17
- [ ] rapidsvn: https://github.com/NixOS/nixpkgs/issues/143949
- [ ] liblastfm: https://github.com/NixOS/nixpkgs/issues/143956
- [ ] smesh: https://github.com/NixOS/nixpkgs/issues/143973

# Warning changes break `-Werror=...`
- [ ] edk2: https://github.com/NixOS/nixpkgs/issues/143951
- [ ] doctest: https://github.com/NixOS/nixpkgs/issues/143965
- [ ] openvino: https://github.com/NixOS/nixpkgs/issues/143972

# Header dependency changes
- [ ] libbitcoin: https://github.com/NixOS/nixpkgs/issues/143952
- [ ] armips: https://github.com/NixOS/nixpkgs/issues/143953
- [ ] crc32c: https://github.com/NixOS/nixpkgs/issues/143957
- [ ] faust: https://github.com/NixOS/nixpkgs/issues/143958
- [ ] intel-graphics-compiler: https://github.com/NixOS/nixpkgs/issues/143959

#  GCC 11 now enforces that comparison objects be invocable as const.
- [ ] perseus: https://github.com/NixOS/nixpkgs/issues/143954
- [ ] exempi: https://github.com/NixOS/nixpkgs/issues/143966

# Ordered pointer comparison with integer
- [ ] mimetic: https://github.com/NixOS/nixpkgs/issues/143955
- [ ] hashdeep: https://github.com/NixOS/nixpkgs/issues/143968

# Unclear
- [ ] monkeysAudio: https://github.com/NixOS/nixpkgs/issues/143960
- [ ] stuntrally: https://github.com/NixOS/nixpkgs/issues/143970

# Explicit porting needed due to gcc version change
- [ ] itk, c3d: https://github.com/NixOS/nixpkgs/issues/143963

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143950
