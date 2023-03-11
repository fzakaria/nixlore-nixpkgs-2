From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torchvision does not build with `cudaSupport = true` override
Date: Sat, 11 Mar 2023 01:47:02 +0000
Message-ID: <220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220586
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I discovered today that overriding torchvision with `cudaSupport = true` does not work. At least not without making corresponding changes to torch. For example,
```
❯ NIX_PATH=.. nix-build -E "with import <nixpkgs> {}; python3Packages.torchvision.override { cudaSupport = true; }" --show-trace
error: No GPU targets specified

       … while evaluating the attribute 'gpuTargetString'

       at /home/sam.ainsworth/external-dev/nixpkgs/pkgs/development/python-modules/torch/default.nix:363:12:

          362|   passthru = {
          363|     inherit cudaSupport cudaPackages gpuTargetString;
             |            ^
          364|     cudaCapabilities = supportedCudaCapabilities;

       … while evaluating 'optionalString'

       at /home/sam.ainsworth/external-dev/nixpkgs/lib/strings.nix:227:5:

          226|     # String to return if condition is true
          227|     string: if cond then string else "";
             |     ^
          228|

       … from call site

       at /home/sam.ainsworth/external-dev/nixpkgs/pkgs/development/python-modules/torchvision/default.nix:68:5:

           67|   #   for cudaPackages to swap in compilers supported by NVCC.
           68|   + lib.optionalString cudaSupport ''
             |     ^
           69|     export CC=${cudatoolkit.cc}/bin/cc

       … while evaluating the attribute 'preConfigure' of the derivation 'python3.10-torchvision-0.14.1'

       at /home/sam.ainsworth/external-dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:294:7:

          293|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          294|       name =
             |       ^
          295|         let

       … while evaluating the attribute 'drvPath'

       at /home/sam.ainsworth/external-dev/nixpkgs/lib/customisation.nix:228:7:

          227|     in commonAttrs // {
          228|       drvPath = assert condition; drv.drvPath;
             |       ^
          229|       outPath = assert condition; drv.outPath;
```
We should either remove this argument and pull `cudaSupport` from torch or improve the ergonomics here somehow.

cc @NixOS/cuda-maintainers

### Steps to reproduce
Checkout nixpkgs at a relatively recent master commit, eg 5e41f1249c5a79e88b6a9f10d4fd20e47b6771db, and then run
```
NIX_PATH=.. nix-build -E "with import <nixpkgs> {}; python3Packages.torchvision.override { cudaSupport = true; }" --show-trace
```
## Technical details
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1030-gcp, Ubuntu, 20.04.5 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(sam.ainsworth): `"home-manager, nixgl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220586
