From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `liblastfm` will fail the build with gcc-11: error: ISO C++17 does not allow dynamic exception specifications
Date: Sun, 31 Oct 2021 08:57:36 +0000
Message-ID: <143956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143956
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` switched to g++17 standard by default:
```
$ nix-build -E 'with import <nixpkgs> {}; liblastfm.override { stdenv = gcc11Stdenv; }'
...
In file included from /build/source/src/fingerprint/Fingerprint.cpp:21:
/build/source/src/fingerprint/Fingerprint.h:74:49: error: ISO C++17 does not allow dynamic exception specifications
   74 |         void generate( FingerprintableSource* ) throw( Error );
      |                                                 ^~~~~
```
### Notify maintainers

@phreedom

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: liblastfm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143956
