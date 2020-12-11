From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Fri, 11 Dec 2020 19:05:56 +0000
Message-ID: <102168.rc541169834@nixpkgs.nixlore.dev>
In-Reply-To: <102168.rc517288264@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.rc517288264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r541169834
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

I have removed the top-level `kdeFrameworks`, `kdeApplications` and `plasma5`, however, I did add in return a `plasma5Packages` which maps to the version of `libsForQt5` that is used for `plasma5`, mainly for NixOS. The plasma packages are obviously used for plasma5 module, but pam also requires kwallet.
