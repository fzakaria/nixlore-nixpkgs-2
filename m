From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to qgis and grass packaging, introduce qgis-ltr derivation (revised)
Date: Tue, 25 Jan 2022 18:49:31 +0000
Message-ID: <156747.rc792022064@nixpkgs.nixlore.dev>
In-Reply-To: <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
References: <156747@nixpkgs.nixlore.dev> <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156747#discussion_r792022064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28229,9 +28229,11 @@ with pkgs;
>  
>    wrapQemuBinfmtP = callPackage ../applications/virtualization/qemu/binfmt-p-wrapper.nix { };
>  
> -  qgis-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/unwrapped.nix {
> -    withGrass = false;
> -  };
> +  qgis-ltr-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/unwrapped-ltr.nix { };

are the unwrapped versions ever expected to be used?

If not, I would like push them into the wrapped expressions. and just expose them as something like `qgis-litr.passthru.unwrapped` or something similar.
