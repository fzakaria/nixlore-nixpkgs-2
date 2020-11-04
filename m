From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Wed, 04 Nov 2020 12:05:56 +0000
Message-ID: <102168.rc517296845@nixpkgs.nixlore.dev>
In-Reply-To: <102168.rc517288264@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.rc517288264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r517296845
X-GitHub-Login: FRidh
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

Right. I added this here for backwards-compatibility.

I think we should get rid of it, and link to each of the applications here, via `qt-packages.nix`. So, you would something like `inherit (libsForQt5) dolphin;`, which is like how it was before.

It means undoing use of `aliases.nix` for the applications, which I think in retrospect was an incorrect solution.
