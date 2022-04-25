From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add systemd stage 1 support
Date: Mon, 25 Apr 2022 21:48:52 +0000
Message-ID: <170136.rc858054123@nixpkgs.nixlore.dev>
In-Reply-To: <170136.patch.acca3f4b812c@nixpkgs.nixlore.dev>
References: <170136@nixpkgs.nixlore.dev> <170136.patch.acca3f4b812c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170136#discussion_r858054123
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -4,7 +4,10 @@ with lib;
>  
>  let
>  
> -  inherit (pkgs) plymouth nixos-icons;
> +  inherit (pkgs) nixos-icons;
> +  plymouth = pkgs.plymouth.override {
> +    systemd = config.boot.initrd.systemd.package;
> +  };

I feel like the plymouth pkg should just always use the stage1 systemd package, no?
