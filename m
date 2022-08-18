From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: 8.5.0 -> 8.6.0, bugfixes
Date: Thu, 18 Aug 2022 12:08:54 +0000
Message-ID: <187211.rc949048465@nixpkgs.nixlore.dev>
In-Reply-To: <187211.patch.3e373de30151@nixpkgs.nixlore.dev>
References: <187211@nixpkgs.nixlore.dev> <187211.patch.3e373de30151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187211#discussion_r949048465
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -282,7 +282,7 @@ in
>        setuid = true;
>        owner = "root";
>        group = "root";
> -      source = "/run/${dirName}/nix-helpers/qemu-bridge-helper";
> +      source = "${cfg.qemu.package}/libexec/qemu-bridge-helper";

I wonder, is there any reason to still symlink `qemu-bridge-helper` into nix-helpers on ln311?
