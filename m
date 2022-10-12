From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: fix build on darwin
Date: Wed, 12 Oct 2022 18:52:07 +0000
Message-ID: <195216.rc993796506@nixpkgs.nixlore.dev>
In-Reply-To: <195216.patch.fcf02643f40c@nixpkgs.nixlore.dev>
References: <195216@nixpkgs.nixlore.dev> <195216.patch.fcf02643f40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195216#discussion_r993796506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pdal/default.nix b/pkgs/development/libraries/pdal/default.nix
> @@ -8,6 +8,7 @@
>  , gdal
>  , hdf5-cpp
>  , LASzip
> +, enableE57 ? !libe57format.meta.broken

```suggestion
, enableE57 ? lib.meta.availableOn pkgs.stdenv.hostPlatform libe57format
```
