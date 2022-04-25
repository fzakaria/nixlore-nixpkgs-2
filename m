From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add systemd stage 1 support
Date: Mon, 25 Apr 2022 21:59:25 +0000
Message-ID: <170136.rc858059999@nixpkgs.nixlore.dev>
In-Reply-To: <170136.rc858054123@nixpkgs.nixlore.dev>
References: <170136@nixpkgs.nixlore.dev> <170136.rc858054123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170136#discussion_r858059999
X-GitHub-Login: ElvishJerricco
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

I believe that's what this line does. Causes it to be built with the systemd that we put into stage 1. It's not specifically the `systemdStage1` package because if users (or e.g. the eventual networkd module) set `config.boot.initrd.systemd.package` to something else, we don't want two systemd paths in initird.
