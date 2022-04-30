From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 30 Apr 2022 07:25:34 +0000
Message-ID: <168826.rc862321991@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r862321991
X-GitHub-Login: NickCao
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

What's the purpose of this?
