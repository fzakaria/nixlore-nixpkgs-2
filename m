From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Thu, 26 May 2022 07:56:10 +0000
Message-ID: <168826.rc882415300@nixpkgs.nixlore.dev>
In-Reply-To: <168826.rc882400946@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.rc882400946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r882415300
X-GitHub-Login: Madouura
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

Yep, that's it.
I found it easier to update it via serial with xmodem with picocom.
