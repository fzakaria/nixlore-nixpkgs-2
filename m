From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 08:23:47 +0000
Message-ID: <146795.rc775120113@nixpkgs.nixlore.dev>
In-Reply-To: <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r775120113
X-GitHub-Login: ju1m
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

This could be done with `BindReadOnlyPaths=["${pkgs.nettools}/bin/route:/usr/bin/route" "${pkgs.nettools}/bin/ifconfig:/usr/bin/ifconfig" ]` and `UMask="006"`.
