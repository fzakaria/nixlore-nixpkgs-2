From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: allow building UEFI images
Date: Wed, 26 Oct 2022 05:14:12 +0000
Message-ID: <182759.rc1005231422@nixpkgs.nixlore.dev>
In-Reply-To: <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
References: <182759@nixpkgs.nixlore.dev> <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182759#discussion_r1005231422
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -122,9 +139,33 @@ with lib;
> [...]
> +      {
> +        assertion = partitionTableType == "legacy+gpt" -> config.proxmox.qemuConf.bios == "seabios";
> +        message = "'legacy+gpt' disk partitioning requires 'seabios' bios";
> +      }
> +    ];
>      system.build.VMA = import ../../lib/make-disk-image.nix {
>        name = "proxmox-${cfg.filenameSuffix}";
> +      partitionTableType = partitionTableType;

```suggestion
      inherit partitionTableType;
```
