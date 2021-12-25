From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 11:25:16 +0000
Message-ID: <146795.rc775132529@nixpkgs.nixlore.dev>
In-Reply-To: <146795.rc775120113@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.rc775120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r775132529
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -0,0 +1,46 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  tetrd-init = pkgs.writeShellScript "tetrd-init" ''
> +    mkdir -p /usr/bin
> +    ln -sf ${pkgs.nettools}/bin/{route,ifconfig} /usr/bin
> +  '';

We tried that already, and there was no way to get it to execute, thus why I tried linking again.
