From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: fix type error for haskellPackages
Date: Mon, 01 Feb 2021 15:37:15 +0000
Message-ID: <111534.rc567919178@nixpkgs.nixlore.dev>
In-Reply-To: <111534.rc567847211@nixpkgs.nixlore.dev>
References: <111534@nixpkgs.nixlore.dev> <111534.rc567847211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111534#discussion_r567919178
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -43,7 +43,7 @@ in {
>        haskellPackages = mkOption {
>          default = pkgs.haskellPackages;
>          defaultText = "pkgs.haskellPackages";
> -        type = types.package;
> +        type = types.functionTo (types.listOf types.package);

@roberth Oh actually are you sure `attrsOf unspecified` is okay here? I think it would still evaluate all derivations since `attrsOf` is strict in values.
