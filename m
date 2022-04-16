From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 16 Apr 2022 00:05:59 +0000
Message-ID: <168826.c1100477200@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1100477200
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should also mention I'm holding off on release notes until everything is properly building and I can test it on my hardware.
Currently, with an iso.nix (such as below) and ``nix-build nixos -A config.system.build.sdImage -I nixos-config=iso.nix`` at the nixpkgs root directory, it does build and generate an image (zst).
```nix
{ config, ... }:

{
  imports = [ "/home/mado/Documents/Development/nixpkgs/nixos/modules/installer/sd-card/sd-image-riscv64-visionfive-installer.nix" ];

  nixpkgs.crossSystem = {
    config = "riscv64-unknown-linux-gnu";
    system = "riscv64-linux";
  };
}
```

Edit: ``config.allowUnsupportedSystem = true;`` not needed.
