From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 14:27:49 +0000
Message-ID: <209325.rc1069524887@nixpkgs.nixlore.dev>
In-Reply-To: <209325.rc1064223409@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.rc1064223409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069524887
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -1,8 +1,9 @@
>  { config, lib, pkgs, ... }:
>  
> -with lib;
> -
>  let
> +  inherit (lib)
> +    literalExpression mdDoc mkIf mkMerge mkOption mkRenamedOptionModule types;

The "idea" of my change is just getting rid of `with`. 

For this draft phase, I believe it is easier to use `inherit (lib) every thing that was called;`. It will help a future automation.

I have no problem in prefixing `lib.` This can be done with the help of an Emacs quick&dirty magic keystroke. Indeed I will do this tonight.

I am more reticent about "using lib more locally". It is becoming ridiculous to see "mkDefault" in a line and "lib.mdDoc" in the next one.

And it is depressing to look at `meta = with pkgs.lib.maintainers; { maintainers = []; };`. Such a heavy machinery to empty lists?
