From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkgs.vector doesn't build on master nor release 21.05
Date: Sat, 07 Aug 2021 06:20:11 +0000
Message-ID: <132976.c894612546@nixpkgs.nixlore.dev>
In-Reply-To: <132976@nixpkgs.nixlore.dev>
References: <132976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132976#issuecomment-894612546
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 21.05 - e06ef38b52e8f483f837a69f37bd096a2ddf793e

On master - d6732c5f6a90f8edfbc5304053c2e31cf73589f4

I don't use nix channels. I build directly from the nixpkgs source.

```
»» ~/Projects/nixpkgs
 ♜ git rev-parse HEAD                                                                                                          (master) pts/3 16:20:31
d6732c5f6a90f8edfbc5304053c2e31cf73589f4

»» ~/Projects/nixpkgs
 ♜ nix-build ./default.nix --attr vector                                                                                       (master) pts/3 16:19:42
these derivations will be built:
  /nix/store/5d5pyvrbkk115ch2mdkwni5jwd2204sm-vector-0.15.1.drv
building '/nix/store/5d5pyvrbkk115ch2mdkwni5jwd2204sm-vector-0.15.1.drv'...
unpacking sources
unpacking source archive /nix/store/f3v8r64wi1ma3a1ink78dw4vqmjcw9c4-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/7kabx5jdywv8zlswmsdm0rmy25aw3dy0-vector-0.15.1-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source//Cargo.lock and /build/vector-0.15.1-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/c++ cargo build -j 8 --target x86_64-unknown-linux-gnu --frozen --release --no-default-features --features sources-http,sources-socket,sources-vector,transforms-swimlanes,sinks-http,sinks-socket,sinks-vector,leveldb,leveldb/leveldb-sys-2,jemallocator
error: Package `vector v0.15.1 (/build/source)` does not have the feature `jemallocator`
builder for '/nix/store/5d5pyvrbkk115ch2mdkwni5jwd2204sm-vector-0.15.1.drv' failed with exit code 101
error: build of '/nix/store/5d5pyvrbkk115ch2mdkwni5jwd2204sm-vector-0.15.1.drv' failed
```
