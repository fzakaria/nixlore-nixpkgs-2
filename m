From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: fix type error for haskellPackages
Date: Mon, 01 Feb 2021 15:36:22 +0000
Message-ID: <111534.rc567918330@nixpkgs.nixlore.dev>
In-Reply-To: <111534.rc567847211@nixpkgs.nixlore.dev>
References: <111534@nixpkgs.nixlore.dev> <111534.rc567847211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111534#discussion_r567918330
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

I've been wanting to add a `types.primitive "set"`-like type, which would just ensure that `builtins.typeOf <definition> == "set"`, but otherwise not recurse any further. This could be used here.

Another alternative would be to introduce `types.rawValue`, which wouldn't do any checks on the definitions. Then `types.lazyAttrsOf types.rawValue` could be used here.
