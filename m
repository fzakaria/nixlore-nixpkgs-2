From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Sun, 16 Apr 2023 14:14:36 +0000
Message-ID: <207039.rc1167934401@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1167934401
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -749,10 +733,22 @@ in
> [...]
> +      OVMF = mkOption {
> +        type = types.package;
> +        default = (pkgs.OVMF.override {
> +          secureBoot = cfg.useSecureBoot;
> +        }).fd;
> +        defaultText = ''(pkgs.OVMF.override {
> +          secureBoot = cfg.useSecureBoot;
> +        }).fd;'';

```suggestion
        }).fd'';
```

Same as above
