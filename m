From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binaryen: 102 -> 105; emscripten: 3.0.0 -> 3.1.10
Date: Tue, 17 May 2022 15:29:40 +0000
Message-ID: <172741.c1129014140@nixpkgs.nixlore.dev>
In-Reply-To: <172741@nixpkgs.nixlore.dev>
References: <172741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172741#issuecomment-1129014140
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing a rebase of #172207 on top of this (to determine potential breakage), `emscriptenPackages.zlib` and `emscriptenPackages.json_c` still continue to build as noted on that PR, but the otherwise fixed `emscriptenPackages.libxml2` now fails with the following error:

```
$ nix-build $NIXPKGS -A emscriptenPackages.libxml2
this derivation will be built:
  /nix/store/8qid47b023i2vx7wv1q2ixbjk1a70p8m-emscripten-libxml2-2.9.14.drv
building '/nix/store/8qid47b023i2vx7wv1q2ixbjk1a70p8m-emscripten-libxml2-2.9.14.drv'...
unpacking sources
unpacking source archive /nix/store/x8swlr47ad8y0v15ssbq2c8x5abnn602-libxml2-2.9.14.tar.xz
source root is libxml2-2.9.14
setting SOURCE_DATE_EPOCH to timestamp 1651491766 of file libxml2-2.9.14/libxml2.spec
patching sources
applying patch /nix/store/frr6f2hq56j6b4wc0bsklaqskjsagqc0-utf8-xmlErrorFuncHandler.patch
patching file python/libxml.c
Hunk #1 succeeded at 1621 (offset 1 line).
Hunk #2 succeeded at 1638 (offset 1 line).
autoreconfPhase
autoreconfPhase not used...
configuring
configure: ./configure --prefix=/nix/store/11kprvkv7gs87l1sgl1hl1l76kw6pk61-emscripten-libxml2-2.9.14 --without-python
checking whether to enable maintainer-specific portions of Makefiles... yes
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for a BSD-compatible install... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking for gcc... /nix/store/flviblq5i53jgpzj8s5dpw3pdppxycpl-emscripten-3.1.10/bin/emcc
checking whether the C compiler works... no
configure: error: in `/build/libxml2-2.9.14':
configure: error: C compiler cannot create executables
See `config.log' for more details
emconfigure: error: './configure --prefix=/nix/store/11kprvkv7gs87l1sgl1hl1l76kw6pk61-emscripten-libxml2-2.9.14 --without-python' failed (returned 77)
error: builder for '/nix/store/8qid47b023i2vx7wv1q2ixbjk1a70p8m-emscripten-libxml2-2.9.14.drv' failed with exit code 1
```
