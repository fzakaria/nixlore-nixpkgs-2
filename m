From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Sun, 12 Dec 2021 22:35:37 +0000
Message-ID: <150286.rc767338075@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.f707c481eea5@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.f707c481eea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r767338075
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27778,12 +27778,18 @@ with pkgs;
> [...]
>    qgis-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/unwrapped.nix {
> -    withGrass = false;
> +    withGrass = true;
>    };
>  
>    qgis = callPackage ../applications/gis/qgis { };
>  
> +  qgis-ltr = callPackage ../applications/gis/qgis/ltr.nix { };

Sorry, but the ordering annoys me here. Could you group `qgis-ltr` and `qgis-ltr-unwrapped` together?
