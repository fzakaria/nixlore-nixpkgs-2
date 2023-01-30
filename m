From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Mon, 30 Jan 2023 17:15:17 +0000
Message-ID: <207552.c1409008381@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1409008381
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone (with flakes) wants bleeding-edge mesa (from git), with llvm15+mesa from staging-next, and with a fallback entry:

1) add these flakes inputs:
```
staging-next.url = "github:NixOS/nixpkgs/staging-next";
mesa-git-src = {
  url = "github:chaotic-aur/mesa-mirror/main";
  flake = false;
};
```
2) forward them through `specialArgs`;
3) add this module to your output:
```nix
{ pkgs, lib, mesa-git-src, staging-next, ... }:
let
  future = staging-next.legacyPackages.${pkgs.system};

  mesaGitApplier = base: base.mesa.overrideAttrs (fa: {
    version = "23.0.99";
    src = mesa-git-src;
    buildInputs = fa.buildInputs ++ [ base.zstd base.libunwind base.lm_sensors ];
    mesonFlags = lib.lists.remove "-Dgallium-rusticl=true" fa.mesonFlags; # fails to find "valgrind.h" with 23.0+ codebase
  });

  mesa-bleeding = mesaGitApplier future;
  lib32-mesa-bleeding = mesaGitApplier future.pkgsi686Linux;
in {
  # Apply latest mesa in the system
  hardware.opengl.package = mesa-bleeding.drivers;
  hardware.opengl.package32 = lib32-mesa-bleeding.drivers;
  hardware.opengl.extraPackages = [ mesa-bleeding.opencl ];

  # Creates a second boot entry without latest drivers
  specialisation.stable-mesa.configuration = {
    system.nixos.tags = [ "stable-mesa" ];
    hardware.opengl.package = lib.mkForce pkgs.mesa.drivers;
    hardware.opengl.package32 = lib.mkForce pkgs.pkgsi686Linux.mesa.drivers;
  };
}
```
