From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to qgis and grass packaging, introduce qgis-ltr derivation (revised)
Date: Tue, 25 Jan 2022 20:07:40 +0000
Message-ID: <156747.rc792078817@nixpkgs.nixlore.dev>
In-Reply-To: <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
References: <156747@nixpkgs.nixlore.dev> <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156747#discussion_r792078817
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
> @@ -1,8 +1,12 @@
> [...]
> -, qgis-ltr-unwrapped, extraPythonPackages ? (ps: [ ])
> +, extraPythonPackages ? (ps: [ ])
> +, libsForQt5
>  }:
>  with lib;
>  symlinkJoin rec {
> +
> +  qgis-ltr-unwrapped = libsForQt5.callPackage ./unwrapped-ltr.nix {  };

personal tastes, to avoid issues around  `$qgis-ltr-unwrapped` in build
```suggestion
let
  qgis-ltr-unwrapped = libsForQt5.callPackage ./unwrapped-ltr.nix {  };
symlinkJoin rec {
```
