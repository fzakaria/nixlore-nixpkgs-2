From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The pkgs.vector doesn't build on master nor release 21.05
Date: Sat, 07 Aug 2021 05:31:58 +0000
Message-ID: <132976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132976
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `pkgs.vector` has build failures from release-21.05 branch and on master branch.

### Steps To Reproduce

On release-21.05:

```
nix-repl> :b pkgs.vector
builder for '/nix/store/9nhxid2j8k1nh42xxgfa6k1yfr1qlm87-vector-0.13.1.drv' failed with exit code 101; last 10 log lines:
  Finished cargoSetupPostUnpackHook
  patching sources
  Executing cargoSetupPostPatchHook
  Validating consistency between /build/source//Cargo.lock and /build/vector-0.13.1-vendor.tar.gz/Cargo.lock
  Finished cargoSetupPostPatchHook
  configuring
  building
  Executing cargoBuildHook
  ++ env CC_x86_64-unknown-linux-gnu=/nix/store/74kv08wjf06ifgk4dxrnra4qhzr5s1w4-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/74kv08wjf06ifgk4dxrnra4qhzr5s1w4-gcc-wrapper-10.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/74kv08wjf06ifgk4dxrnra4qhzr5s1w4-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/74kv08wjf06ifgk4dxrnra4qhzr5s1w4-gcc-wrapper-10.3.0/bin/c++ cargo build -j 8 --target x86_64-unknown-linux-gnu --frozen --release --no-default-features --features sources-http,sources-socket,sources-vector,transforms-swimlanes,sinks-http,sinks-socket,sinks-vector,leveldb,leveldb/leveldb-sys-2,jemallocator
  error: Package `vector v0.13.1 (/build/source)` does not have the feature `transforms-swimlanes`
[0 built (1 failed), 119 copied (1734.7 MiB), 305.0 MiB DL]
error: build of '/nix/store/9nhxid2j8k1nh42xxgfa6k1yfr1qlm87-vector-0.13.1.drv' failed
```

On master:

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

### Notify maintainers

@happysalada 

@thoughtpolice 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, Matrix Central, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132976
