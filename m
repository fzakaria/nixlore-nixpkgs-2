From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 24 Dec 2020 04:46:02 +0000
Message-ID: <105026.c750738650@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-750738650
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go is similar: the only version that supports running on `aarch64-darwin` is go1.16beta1. Plus currently it's bootstrapped from go1.4 (or go1.8 for `aarch64-linux`). When building Go packages I get the error much earlier, with `ctags`:

```
In file included from main.c:62:
/nix/store/0h6ph92qdxpj0p9w22jd3bmkx9lp8mh6-libSystem-11.0.0/include/dirent.h:80:2: error: use of undeclared identifier 'unused'
        __unused long   __padding; /* (__dd_rewind space left for bincompat) */
        ^
/nix/store/0h6ph92qdxpj0p9w22jd3bmkx9lp8mh6-libSystem-11.0.0/include/sys/cdefs.h:161:40: note: expanded from macro '__unused'
#define __unused        __attribute__((__unused__))
                                       ^
./general.h:60:37: note: expanded from macro '__unused__'
# define __unused__  __attribute__((unused))
                                    ^
1 error generated.
```

One interesting thing I noticed while playing with Nix on M1 is that `aarch64` binaries are larger:

* `libev`:

```
$ file /nix/store/*-libev-4.33/lib/libev.4.dylib
/nix/store/2s50h5xdrsz1dh29ksbd8xgqh2v854aa-libev-4.33/lib/libev.4.dylib: Mach-O 64-bit dynamically linked shared library arm64
/nix/store/clzf2x1bdwqygyb7blwdw7yvvf91b6qa-libev-4.33/lib/libev.4.dylib: Mach-O 64-bit dynamically linked shared library arm64
/nix/store/dfn5325pqdis2g3raw059wi5zxnlfmw0-libev-4.33/lib/libev.4.dylib: Mach-O 64-bit dynamically linked shared library x86_64
/nix/store/zlqnnp63xhnyz253g4f23kj5va6g4qiw-libev-4.33/lib/libev.4.dylib: Mach-O 64-bit dynamically linked shared library arm64

$ ls -l /nix/store/*-libev-4.33/lib/libev.4.dylib
-r-xr-xr-x  1 ivan  admin  75904 Dec 31  1969 /nix/store/2s50h5xdrsz1dh29ksbd8xgqh2v854aa-libev-4.33/lib/libev.4.dylib
-r-xr-xr-x  1 ivan  admin  75904 Dec 31  1969 /nix/store/clzf2x1bdwqygyb7blwdw7yvvf91b6qa-libev-4.33/lib/libev.4.dylib
-r-xr-xr-x  1 ivan  admin  49408 Dec 31  1969 /nix/store/dfn5325pqdis2g3raw059wi5zxnlfmw0-libev-4.33/lib/libev.4.dylib
-r-xr-xr-x  1 ivan  admin  75904 Dec 31  1969 /nix/store/zlqnnp63xhnyz253g4f23kj5va6g4qiw-libev-4.33/lib/libev.4.dylib
```

* `jq`:

```
$ file /nix/store/*-jq-1.6-bin/bin/jq
/nix/store/hcl24glm0i9rzva0f96r4yagmj2n2w1k-jq-1.6-bin/bin/jq: Mach-O 64-bit executable x86_64
/nix/store/qhbxcrsp370mff7rbmzvk2l2f01mpgnx-jq-1.6-bin/bin/jq: Mach-O 64-bit executable arm64

$ ls -l /nix/store/*-jq-1.6-bin/bin/jq
-r-xr-xr-x  1 ivan  admin  25148 Dec 31  1969 /nix/store/hcl24glm0i9rzva0f96r4yagmj2n2w1k-jq-1.6-bin/bin/jq
-r-xr-xr-x  1 ivan  admin  55600 Dec 31  1969 /nix/store/qhbxcrsp370mff7rbmzvk2l2f01mpgnx-jq-1.6-bin/bin/jq
```
