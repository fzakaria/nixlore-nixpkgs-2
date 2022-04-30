From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 30 Apr 2022 07:49:54 +0000
Message-ID: <168826.rc862326768@nixpkgs.nixlore.dev>
In-Reply-To: <168826.rc862321991@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.rc862321991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r862326768
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-visionfive.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-visionfive.nix
> @@ -0,0 +1,52 @@
> [...]
> +    };
> +  };
> +
> +  sdImage = {
> +    imageName = "${config.sdImage.imageBaseName}-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}-visionfive.img";
> +
> +    populateFirmwareCommands = ''
> +      cp ${pkgs.bootrom-visionfive}/bootrom.bin firmware/opensbi_u-boot_visionfive.bin

Specifically, we can use ``load`` to load a binary from the sd card, and use ``sf update`` to overwrite the relevant portion of flash.
