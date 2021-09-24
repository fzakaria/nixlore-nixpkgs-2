From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigtool: 0.1.0 -> 0.1.2
Date: Fri, 24 Sep 2021 06:35:40 +0000
Message-ID: <139272.c926382518@nixpkgs.nixlore.dev>
In-Reply-To: <139272@nixpkgs.nixlore.dev>
References: <139272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139272#issuecomment-926382518
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, all of the dependencies of stdenvBootstrapTools.aarch64-darwin built, but it fell down at the end:

```
Adding @executable_path to rpath in /nix/store/hxzxaf5xsx57aypabak1gv985mv8wdxl-stdenv-bootstrap-tools-aarch64-apple-darwin/bin/xz
Adding @executable_path to rpath in /nix/store/hxzxaf5xsx57aypabak1gv985mv8wdxl-stdenv-bootstrap-tools-aarch64-apple-darwin/bin/yes
/nix/store/x6l53zq05jw3na1310h5p2f2j9ghjri3-aarch64-apple-darwin-cctools-binutils-darwin-949.0.1/bin/aarch64-apple-darwin-strip: changes being made to the file will invalidate the code signature in: /nix/store/hxzxaf5xsx57aypabak1gv985mv8wdxl-stdenv-bootstrap-tools-aarch64-apple-darwin/on-server/bzip2
/nix/store/x6l53zq05jw3na1310h5p2f2j9ghjri3-aarch64-apple-darwin-cctools-binutils-darwin-949.0.1/bin/aarch64-apple-darwin-strip: changes being made to the file will invalidate the code signature in: /nix/store/hxzxaf5xsx57aypabak1gv985mv8wdxl-stdenv-bootstrap-tools-aarch64-apple-darwin/on-server/cpio
/nix/store/x6l53zq05jw3na1310h5p2f2j9ghjri3-aarch64-apple-darwin-cctools-binutils-darwin-949.0.1/bin/aarch64-apple-darwin-strip: changes being made to the file will invalidate the code signature in: /nix/store/hxzxaf5xsx57aypabak1gv985mv8wdxl-stdenv-bootstrap-tools-aarch64-apple-darwin/on-server/mkdir
fatal error: codesign_allocate: input file: /private/tmp/nix-build-stdenv-bootstrap-tools-aarch64-apple-darwin.drv-0/tmp.grkHCMmh1B/sh does not contain a matching architecture for specified '-a x86_64 6848' option
libc++abi.dylib: terminating with uncaught exception of type std::runtime_error: codesign_failed: 1
/nix/store/9wzxl68k1fh3szrs1v2vflpjibr29aqr-signing-utils: line 11: 31274 Abort trap: 6           CODESIGN_ALLOCATE=/nix/store/6byzjwwmv9mchxbyjdhvwp4hl81rjsdc-aarch64-apple-darwin-cctools-port-949.0.1/bin/aarch64-apple-darwin-codesign_allocate /nix/store/xd4q4045h0q39474mn53ng877bp0fzhk-sigtool-0.1.1/bin/codesign -f -s - "$tmpdir/$(basename "$1")"
builder for '/nix/store/4nwjn9zimjwp72n81kfx67c2mhdwhwx4-stdenv-bootstrap-tools-aarch64-apple-darwin.drv' failed with exit code 134
cannot build derivation '/nix/store/bpp8lnqx783qmakkh9ym88q61bmph7zk-stdenv-bootstrap-tools-aarch64-apple-darwin.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bpp8lnqx783qmakkh9ym88q61bmph7zk-stdenv-bootstrap-tools-aarch64-apple-darwin.drv' failed
```
