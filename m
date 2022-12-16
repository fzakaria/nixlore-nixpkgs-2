From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to overwrite /lib/firmware/ath11k/WCN6855/hw2.0/board-2.bin with a custom file / update ath11k
Date: Fri, 16 Dec 2022 11:10:11 +0000
Message-ID: <206381.c1354571394@nixpkgs.nixlore.dev>
In-Reply-To: <206381@nixpkgs.nixlore.dev>
References: <206381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206381#issuecomment-1354571394
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, here is the iso.nix file i made :
```nix
{ config, pkgs, ... }:

let ath11_file = builtins.fetchurl {
  url = "https://github.com/kvalo/ath11k-firmware/raw/771599eb9b6dfd6c7ccea875b550734fa0fcefc9/WCN6855/hw2.0/board-2.bin";
  sha256 = "06hcgjr7qwfi1vh3rv11m0hkx5qdkbjjhny6yb0d7iyyrgs3zn8v";
};

ath11k_blade = pkgs.runCommandNoCC "ath11k_blade" {} ''
  mkdir -p $out/lib/firmware/WCN6855/hw2.0/
  cp ${ath11_file} $out/lib/firmware/WCN6855/hw2.0/board-2.bin
'';
in
  {
    imports = [
      <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>

    # Provide an initial copy of the NixOS channel so that the user
    # doesn't need to run "nix-channel --update" first.
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
  ];
  isoImage.squashfsCompression = "gzip -Xcompression-level 1";

  # hardware.firmware = [ pkgs.wireless-regdb ath11k_blade ];
  hardware.firmware = [ ath11k_blade ];
  boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;

  console.keyMap = "fr";
}
```
