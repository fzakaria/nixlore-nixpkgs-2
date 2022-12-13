From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/dolibarr: decouple nginx and let other web servers be used
Date: Tue, 13 Dec 2022 16:41:55 +0000
Message-ID: <205765.rc1047422395@nixpkgs.nixlore.dev>
In-Reply-To: <205765.rc1047398714@nixpkgs.nixlore.dev>
References: <205765@nixpkgs.nixlore.dev> <205765.rc1047398714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205765#discussion_r1047422395
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -1,11 +1,11 @@
>  { config, pkgs, lib, ... }:
>  let
> -  inherit (lib) any boolToString concatStringsSep isBool isString literalExpression mapAttrsToList mkDefault mkEnableOption mkIf mkOption optionalAttrs types;
> +  inherit (lib) any boolToString concatStringsSep isBool isString mapAttrsToList mkDefault mkEnableOption mkIf mkMerge mkOption optionalAttrs types;

IMHO, this can be cleaned up elsewhere if needed at all, but I prefer to avoid `with X;` as it break static analysis in my text editor
