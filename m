From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:13:24 +0000
Message-ID: <120015.rc694669026@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.dc756fe78f9f@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.dc756fe78f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r694669026
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -714,6 +731,16 @@ in
>              noCheck = true; # fsck fails on a r/o filesystem
>            };
>        });
> +    boot.initrd.extraUnits."rw-store.service" = lib.mkIf cfg.writableStore (pkgs.writeText "rw-store.service" ''

Can't we use our regular systemd unit generation for this? It is a trivial unit yet doesn't allow any composition (without adding a unit named `rw-store.service.d/overrides.conf` or such?).
