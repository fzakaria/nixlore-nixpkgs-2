From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Thu, 26 May 2022 07:37:47 +0000
Message-ID: <168826.rc882400946@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r882400946
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-visionfive.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-visionfive.nix
> @@ -0,0 +1,52 @@
> [...]
> +    imageName = "${config.sdImage.imageBaseName}-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}-visionfive.img";
> +
> +    # We have to use custom boot firmware since we do not support
> +    # StarFive's Fedora MMC partition layout. Thus, we include this in
> +    # the image's firmware partition so the user can flash the custom firmware.
> +    populateFirmwareCommands = ''
> +      cp ${pkgs.firmware-visionfive}/opensbi_u-boot_visionfive.bin firmware/opensbi_u-boot_visionfive.bin
> +    '';

how does one flash this custom firmware? Do I need to follow this [VisionFive Quick Start Guide - Appendix B Updating Firmware and U Boot](https://rvspace.org/en/Product/VisionFive/Technical_Documents/VisionFive_Single_Board_Computer_Quick_Start_Guide#appendix-b-updating-firmware-and-u-boot) or is there an easier way?
