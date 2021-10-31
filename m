From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rapidsvn` will fail the build with `gcc-11`: error: ISO C++17 does not allow dynamic exception specifications
Date: Sun, 31 Oct 2021 08:24:06 +0000
Message-ID: <143949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143949
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ nix-build -E 'with import <nixpkgs> {}; rapidsvn.override { stdenv = gcc11Stdenv; }'
...
In file included from client.cpp:29:
/build/rapidsvn-0.12.1/include/svncpp/client.hpp:160:49: error: ISO C++17 does not allow dynamic exception specifications
  160 |            const bool ignore_externals = false) throw(ClientException);
      |                                                 ^~~~~
```
Upstream already ported to `gcc-11` with https://github.com/RapidSVN/RapidSVN/commit/9571e7d5375a5acefe10d7a71c8c8a55380407c9.patch but I did not able to apply it as is as files were moved around.

### Notify maintainers

@viric

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rapidsvn
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143949
