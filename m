From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to qgis and grass packaging, introduce qgis-ltr derivation (revised)
Date: Tue, 25 Jan 2022 20:08:13 +0000
Message-ID: <156747.rc792079203@nixpkgs.nixlore.dev>
In-Reply-To: <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
References: <156747@nixpkgs.nixlore.dev> <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156747#discussion_r792079203
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -1,8 +1,12 @@
> [...]
> +, extraPythonPackages ? (ps: [ ])
> +, libsForQt5
>  }:
>  with lib;
>  symlinkJoin rec {
> +
> +  qgis-unwrapped = libsForQt5.callPackage ./unwrapped.nix {  };
> +

probably move this into a let block, same as other suggestion.
