From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muparser: 2.2.3 -> 2.3.2
Date: Fri, 17 Dec 2021 18:13:50 +0000
Message-ID: <150912.c996922438@nixpkgs.nixlore.dev>
In-Reply-To: <150912@nixpkgs.nixlore.dev>
References: <150912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150912#issuecomment-996922438
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great catch! Also reproducible on linux when clang is enabled:

```
$ nix build --impure --expr 'with import ./.{}; muparser.override { stdenv = clangStdenv; }' -L
...
muparser> CMake Error at /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
muparser>   Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES)
```
