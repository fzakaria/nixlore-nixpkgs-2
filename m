From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Sun, 16 Apr 2023 20:47:52 +0000
Message-ID: <207039.rc1168018000@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1167934291@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1167934291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1168018000
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -365,22 +326,45 @@ in
> [...]
> +          '';
> +        };
> +
> +    virtualisation.bootPartition =
> +      mkOption {
> +        type = types.nullOr types.path;
> +        default = if cfg.useEFIBoot then "${cfg.bootDevice}1" else null;
> +        defaultText = literalExpression ''if cfg.useEFIBoot then "''${cfg.bootDevice}1" else null;'';

Applied
