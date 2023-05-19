From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Fri, 19 May 2023 14:49:39 +0000
Message-ID: <231502.rc1199054260@nixpkgs.nixlore.dev>
In-Reply-To: <231502.rc1196636900@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev> <231502.rc1196636900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#discussion_r1199054260
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -107,8 +107,8 @@ in
>      ldap = {
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.openldap;
> -        defaultText = lib.literalExpression "pkgs.openldap";
> +        default = pkgs.openldap-libxcrypt-legacy;

That's irrelevant to adding a NixOS test that just do a curl check and will force cache all you need in Hydra :).
