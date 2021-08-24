From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:15:04 +0000
Message-ID: <120015.rc694670381@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.78d09d5d9eea@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.78d09d5d9eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r694670381
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -454,7 +454,7 @@ in
>        {
>          symlink = "/etc/modules-load.d/nixos.conf";
>          object = pkgs.writeText "nixos.conf"
> -          (lib.concatStringsSep "\n" (config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules));
> +          (lib.concatStringsSep "\n" config.boot.initrd.kernelModules);

Can you add some rational to "only load the minimum in modules-load.d"? Perhaps we did it over excessive? Would be good to add to the commit message in case this backfires.
