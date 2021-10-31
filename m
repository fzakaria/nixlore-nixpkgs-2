From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `smesh` will fail the build with gcc-11: error: ISO C++17 does not allow dynamic exception specifications
Date: Sun, 31 Oct 2021 10:40:45 +0000
Message-ID: <143973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143973
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` switched to `gnu++17 ` standard by default:
```
$ nix-build -E 'with import <nixpkgs> {}; smesh.override { stdenv = gcc11Stdenv; }'
...
In file included from /build/source/src/SMDS/SMDS_Mesh.cpp:29:
/build/source/inc/SMDS_Mesh.hxx:501:55: error: ISO C++17 does not allow dynamic exception specifications
  501 |   static int CheckMemory(const bool doNotRaise=false) throw (std::bad_alloc);
      |                                                       ^~~~~
/build/source/src/SMDS/SMDS_Mesh.cpp:62:51: error: ISO C++17 does not allow dynamic exception specifications
   62 | int SMDS_Mesh::CheckMemory(const bool doNotRaise) throw (std::bad_alloc)
      |                                                   ^~~~~
```
### Notify maintainers

@gebner

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: smesh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143973
