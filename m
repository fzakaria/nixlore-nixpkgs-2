From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa doesn't cross-compile anymore
Date: Mon, 06 Sep 2021 19:21:25 +0000
Message-ID: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Mesa used to cross-compile fine, but it doesn't anymore. I have a feeling that this is an issue that might need to be discussed upstream, but I'd like to open this for visibility.

I hope someone can help me figure out why it can't find llvm anymore and if or how that can be resolved. Mesa is quite a big beast and it's not that easy to find where it regressed.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A pkgsCross.aarch64-multiplatform.mesa`

The build error
```
Run-time dependency libdrm_nouveau found: YES 2.4.107
Run-time dependency libdrm found: YES 2.4.107
WARNING: Ignoring LLVM CMake dependency because dynamic was requested
llvm-config found: NO need '>= 3.9.0'
Run-time dependency LLVM found: NO (tried cmake and config-tool)
Looking for a fallback subproject for the dependency llvm (modules: bitwriter, engine, mcdisassembler, mcjit, core, executionengine, scalaropts, transformutils, instcombine, native)
Neither a subproject directory nor a llvm.wrap file was found.
Subproject  llvm is buildable: NO (disabling)
Dependency llvm (modules: bitwriter, engine, mcdisassembler, mcjit, core, executionengine, scalaropts, transformutils, instcombine, native) from subproject subprojects/llvm found: NO (subproject failed to configure)

meson.build:1708:2: ERROR: Problem encountered: The following drivers require LLVM: Radv, RadeonSI, SWR, Lavapipe. One of these is enabled, but LLVM is disabled.

A full log can be found at /build/mesa-21.2.1/build/meson-logs/meson-log.txt
error: builder for '/nix/store/2i9d9l42wl268cbl9smkcnds4syc22vy-mesa-aarch64-unknown-linux-gnu-21.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > llvm-config found: NO need '>= 3.9.0'
       > Run-time dependency LLVM found: NO (tried cmake and config-tool)
       > Looking for a fallback subproject for the dependency llvm (modules: bitwriter, engine, mcdisassembler, mcjit, core, executionengine, scalaropts, transformutils, instcombine, native)
       > Neither a subproject directory nor a llvm.wrap file was found.
       > Subproject  llvm is buildable: NO (disabling)
       > Dependency llvm (modules: bitwriter, engine, mcdisassembler, mcjit, core, executionengine, scalaropts, transformutils, instcombine, native) from subproject subprojects/llvm found: NO (subproject failed to configure)
       >
       > meson.build:1708:2: ERROR: Problem encountered: The following drivers require LLVM: Radv, RadeonSI, SWR, Lavapipe. One of these is enabled, but LLVM is disabled.
       >
       > A full log can be found at /build/mesa-21.2.1/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/2i9d9l42wl268cbl9smkcnds4syc22vy-mesa-aarch64-unknown-linux-gnu-21.2.1.drv'.
error: build of '/nix/store/6f2gb9394p00psh74cajzkqqy150zwvf-mesa-aarch64-unknown-linux-gnu-21.2.1.drv' failed
```
### Expected behavior

Mesa cross-compiles properly and can find llvm.

### Additional context

I figured out mesa broke between the change from 21.0.x to 21.1.x. Changing with which llvm version mesa builds does not seem to affect anything (I tried llvm_11). Removing the llvmPackages_latest override on top-level doesn't seem to affect anything.

### Notify maintainers

@primeos @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre312125.21c937f8cb1, nixpkgs-21.11pre303315.16105403bdd"`
 - channels(rick): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgsCross.aarch64-multiplatform.mesa
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136926
