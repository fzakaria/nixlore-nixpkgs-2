From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pcscd: suggest yubikey-personalization, fix restartTriggers
Date: Tue, 20 Jun 2023 16:54:15 +0000
Message-ID: <238474.rc1235546860@nixpkgs.nixlore.dev>
In-Reply-To: <238474.patch.74808f169cf1@nixpkgs.nixlore.dev>
References: <238474@nixpkgs.nixlore.dev> <238474.patch.74808f169cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238474#discussion_r1235546860
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -16,17 +16,14 @@ let
> [...]
>      enable = mkEnableOption (lib.mdDoc "PCSC-Lite daemon");
>  
>      plugins = mkOption {
>        type = types.listOf types.package;
>        default = [ pkgs.ccid ];
>        defaultText = literalExpression "[ pkgs.ccid ]";
> -      example = literalExpression "[ pkgs.pcsc-cyberjack ]";
> +      example = literalExpression "with pkgs; [ libykneomgr pcsc-cyberjack ]";

The [home page][url] of libykneomgr says:

> This project is deprecated and is no longer being maintained.

[url]: https://developers.yubico.com/libykneomgr/

Mentioning a deprecated lib does not sound like a good idea.
