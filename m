From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 21:39:21 +0000
Message-ID: <244941.rc1272785519@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272678860@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272678860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272785519
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
>  { config, lib, pkgs, ... }:
> -
> -with lib;
> -
>  let
> +  inherit (lib) versionAtLeast mkEnableOption mkOption types mdDoc mkIf
> +    optionals mkPackageOption mkRemovedOptionModule mkDefault
> +    mkRenamedOptionModule literalExpression maintainers;

I prefixed all which occured less than 5 times. It became stupid trying to prefix all `mkOption`s and stuff.
