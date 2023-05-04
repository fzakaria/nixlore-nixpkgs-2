From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Thu, 04 May 2023 22:46:48 +0000
Message-ID: <228810.rc1185580576@nixpkgs.nixlore.dev>
In-Reply-To: <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev> <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810#discussion_r1185580576
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -72,32 +74,33 @@ with lib;
> [...]
> -      contents =
> -        [ { object = config.system.build.squashfsStore;
> -            symlink = "/nix-store.squashfs";
> -          }
> -        ];
> -    };
> +    # Append the store to the initrd
> +    boot.initrd.prepend =

```suggestion
    # Prepend the store to the initrd
    boot.initrd.prepend =
```
