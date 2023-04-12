From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: GPU-enabled tests
Date: Wed, 12 Apr 2023 16:43:17 +0000
Message-ID: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description

- [ ] Introduce the new `"cuda"`/`"expose-cuda"` value for `nix.settings.system-features`
  - [ ] Describe a way to handle different cuda capabilities? E.g. at least a way to distinguish between discrete GPUs and jesons
  - [ ] E.g. we could request and declare features such as `cuda-50-60-61-70-75-80-86-89-90` (the set of architectures for which nvidia ships device code in cuda 12.2 for x86_64-linux) and `cuda-53-61-62-70-72-75-80-86-87` (same for `linux-aarch64` a.k.a. jetson). This way the only test-able packages would be ones built to support a wide range of GPU architectures
- [ ] PR1: Introduce into nixpkgs the pre-build-hook script for conditional exposure of cuda `cudaPackages.preBuildHook`. Make the last new-line terminator optional. At this point users may manage their pre-build-hook directly as:
     ```
     nix.settings.pre-build-hook = pkgs.writeScript "nix-pre-build-hook.sh" ''
       ${lib.getExe pkgs.cudaPackages.preBuildHook} --dont-terminate
       # Do more work: ...
       # Exit:
       echo
     '';
     ```
     The job of this `preBuildHook` would be to expose cuda devices to those derivations marked with `requiredSystemFeatures =  [ "cuda" ]`, and only to them. 2023-03-26: Cf. an [example](https://gist.github.com/SomeoneSerge/4832997ab09e4e71301e5469eec3066a), also 2023-07-20: as a [flake](https://github.com/ogoid/nixos-expose-cuda). Thanks to @thufschmitt for pointing out that this behaviour may be implement using pre-build hooks.
     - It may be a good idea to provide an `.override`-able `List str` parameter to the hook's derivation, so that non-NixOS users may specify custom locations for `libcuda.so` different from `addOpenGLRunpath.driverLink`
     - It may be a good idea to devote this hook a paragraph in the nixpkgs manual
- [ ] PR2: Introduce a NixOS module for managing the nix `pre-build-hook`.
  - [ ] Introduce a `bool` option for conditionally exposing cuda devices. The option would enable the hook and extend `system-features`
  - [ ] Introduce a way to test the hook before applying the new generation
  - [ ] Outline the path forward for implementing a more generic module for a composable `pre-build-hook` (not specific to cuda), point out that it doesn't have to come in the same PR


#### Old description:

Test GPU functionality in `passthru.tests`.
Mark GPU tests with something like `requiredSystemFeatures = [ "cuda" ]`.
Conditionally expose `/dev` and `/run/opengl-driver/lib` (and/or whatever is required to make GPU tests work) in `extra-sandbox-paths` for derivations marked with `"cuda"` in `requiredSystemFeatures`.
Ensure normal derivations cannot see these extra paths.
Set up a PoC CI that would run these tests

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225912
