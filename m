From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 12:14:05 +0000
Message-ID: <215056.rc1098581087@nixpkgs.nixlore.dev>
In-Reply-To: <215056.patch.18a0b827500f@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.patch.18a0b827500f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098581087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -54,11 +55,17 @@ stdenv.mkDerivation {
> [...]
>    meta = with lib; {
>      description = "A library to allow applications to export a menu into the Unity Menu bar";
>      homepage = "https://launchpad.net/libappindicator";
>      license = with licenses; [ lgpl21 lgpl3 ];
> +    pkgConfigModules = {
> +      "2" = [ "appindicator-0.1" ];
> +      "3" = [ "appindicator3-0.1" ];
> +    }.${gtkVersion};

We nowhere assert if gtkVersion is 2 or 3. It could also be 4 and then we run into a syntax error which should never happen.
