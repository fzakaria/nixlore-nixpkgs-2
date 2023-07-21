From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud.generate.sh: update script
Date: Fri, 21 Jul 2023 12:35:48 +0000
Message-ID: <244057.rc1270627659@nixpkgs.nixlore.dev>
In-Reply-To: <244057.patch.e44c5c07616e@nixpkgs.nixlore.dev>
References: <244057@nixpkgs.nixlore.dev> <244057.patch.e44c5c07616e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244057#discussion_r1270627659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/nc4nix-shell.nix b/pkgs/servers/nextcloud/packages/nc4nix-shell.nix
> @@ -0,0 +1,21 @@
> +{ pkgs ? import ../../../.. { }
> +}:
> +let
> +  lib = pkgs.lib;
> +  n = lib.mapAttrsToList (_: v: v.version) (
> +      lib.filterAttrs (k: v: builtins.match "nextcloud[0-9]+" k != null && (builtins.tryEval v.version).success)
> +    pkgs);

Can't we regex on the current dir or so? That would probably be faster.
