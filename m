From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Wed, 18 Oct 2023 20:36:15 +0000
Message-ID: <244941.rc1364506854@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1359832160@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1359832160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1364506854
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,998 +1,197 @@
>  { config, lib, pkgs, ... }:
>  
>  let
> -  inherit (lib) literalExpression mdDoc mkEnableOption mkIf mkOption mkPackageOptionMD mkRenamedOptionModule types versionAtLeast;
> +  inherit (lib) mkOption types mdDoc literalExpression;

I believe the original reason was the comment earlier up: if the file were to ever be backported, it would need `mdDoc`. This is probably not going to happen within the remaining time of 23.05, so I could just remove `mdDoc`. But at the same time, there's probably gonna be a big purge after 23.11 anyway, so I think I'll just let them stay for now.
