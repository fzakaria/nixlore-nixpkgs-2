From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Wed, 04 Nov 2020 15:21:36 +0000
Message-ID: <102168.rc517422324@nixpkgs.nixlore.dev>
In-Reply-To: <102168.rc517288264@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.rc517288264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r517422324
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13318,15 +13318,7 @@ in
> [...]
> -      mkFrameworks = import ../development/libraries/kde-frameworks;
> -      attrs = {
> -        inherit libsForQt5;
> -        inherit lib fetchurl;
> -      };
> -    in
> -      recurseIntoAttrs (makeOverridable mkFrameworks attrs);
> +  inherit (libsForQt5) kdeFrameworks;

I agree with @ttuegel on this one as well.

> It means undoing use of `aliases.nix` for the applications, which I think in retrospect was an incorrect solution.

I did it in order to avoid future usage of attributes to be used as inputs from the wider set, vs as inputs from the correct `libsForQt5*` set. It doesn't have to be that way if they'd all be part of qt5-packages.nix.
