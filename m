From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.15.0 -> 0.15.1
Date: Sat, 07 Aug 2021 05:24:25 +0000
Message-ID: <131763.c894607423@nixpkgs.nixlore.dev>
In-Reply-To: <131763@nixpkgs.nixlore.dev>
References: <131763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131763#issuecomment-894607423
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this build failure:

```
nix-repl> :b pkgs.vector
builder for '/nix/store/5d5pyvrbkk115ch2mdkwni5jwd2204sm-vector-0.15.1.drv' failed with exit code 101; last 10 log lines:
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
[0 built (1 failed), 122 copied (2383.4 MiB), 469.0 MiB DL]
error: build of '/nix/store/5d5pyvrbkk115ch2mdkwni5jwd2204sm-vector-0.15.1.drv' failed
```
