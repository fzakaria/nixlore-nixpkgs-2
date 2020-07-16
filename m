From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Thu, 16 Jul 2020 07:47:58 +0000
Message-ID: <92219.c659224506@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-659224506
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley I'm trying to test 3.5.x to see if that improves stability but I'm hitting this problem with nixpkgs master:

```
while evaluating definitions from `/home/luke/git/nixpkgs/nixos/modules/hardware/opengl.nix':
while evaluating 'dischargeProperties' at /home/luke/git/nixpkgs/lib/modules.nix:467:25, called from /home/luke/git/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'value' at /home/luke/git/nixpkgs/lib/types.nix:269:40:
while evaluating the attribute 'passAsFile' of the derivation 'opengl-drivers' at /home/luke/git/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'src' of the derivation 'rocm-opencl-icd' at /home/luke/git/nixos-rocm/pkgs/development/libraries/rocm-opencl-icd.nix:5:3:
while evaluating the attribute 'text' of the derivation 'amdocl64.icd' at /home/luke/git/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildInputs' of the derivation 'rocm-opencl-runtime-3.5.0' at /home/luke/git/nixos-rocm/pkgs/development/libraries/rocm-opencl-runtime.nix:25:3:
while evaluating the attribute 'buildInputs' of the derivation 'rocclr-3.5.0' at /home/luke/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'comgr-3.5.0' at /home/luke/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'depsTargetTargetPropagated' of the derivation 'clang-unwrapped-wrapper-3.5.0' at /home/luke/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating 'getOutput' at /home/luke/git/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /home/luke/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:160:17, called from undefined position:
while evaluating anonymous function at /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:27:22, called from undefined position:
while evaluating 'removeDistribute' at /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:15:22, called from /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:27:29:
while evaluating 'isDerivation' at /home/luke/git/nixpkgs/lib/attrsets.nix:305:18, called from /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:16:8:
while evaluating 'removeRecurseForDerivations' at /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:8:33, called from /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:28:31:
while evaluating 'checkInPkgs' at /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:22:20, called from /home/luke/git/nixpkgs/pkgs/top-level/aliases.nix:29:32:
libstdcxx hook has been removed because cc-wrapper is now directly aware of the c++ standard library intended to be used.
```

Any tips for toubleshooting? Should I report this somewhere else?
