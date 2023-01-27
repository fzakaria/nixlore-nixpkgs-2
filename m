From: "adrianord" <adrianord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cargo-watch` fails to build on `aarch64-darwin`
Date: Fri, 27 Jan 2023 17:14:07 +0000
Message-ID: <212987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212987
X-GitHub-Login: adrianord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. use nixos-unstable
2. add `cargo-watch` to packages home packages
3. `darwin-rebuild build`

### Build log
```
error: builder for '/nix/store/3wlhj4wl1n0drg4pfali9zvknpm22pgr-cargo-watch-8.3.0.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:warning=1 error generated.
       >   exit status: 1
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/bwscr98440mhhlg556fqhp5ll2fxnfic-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.0" "-o" "/private/tmp/nix-build-cargo-watch-8.3.0.drv-0/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-28e3d9696f162bc7/out/objc/notify.o" "-c" "objc/notify.m" with args "cc" did not execute successfully (status code exit status: 1).
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/3wlhj4wl1n0drg4pfali9zvknpm22pgr-cargo-watch-8.3.0.drv'.
```

### Notify maintainers
@xrelkd 
@ivan 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - channels(aordonez): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212987
