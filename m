From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Wed, 04 Nov 2020 11:49:14 +0000
Message-ID: <102168.rc517288264@nixpkgs.nixlore.dev>
In-Reply-To: <102168.patch.8646eeebf5af@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.patch.8646eeebf5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r517288264
X-GitHub-Login: ttuegel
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

Exposing a default `kdeFrameworks` attribute at the top level is going to perpetuate the problem we already have with packages importing dependencies from the wrong set. All Qt packages that depend on KDE Frameworks must import those libraries with `libsForQt5*`, so why should this be here?
