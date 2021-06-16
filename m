From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwloc: 2.4.1 -> 2.5.0
Date: Wed, 16 Jun 2021 15:50:43 +0000
Message-ID: <127077.rc652823427@nixpkgs.nixlore.dev>
In-Reply-To: <127077.patch.c37549677265@nixpkgs.nixlore.dev>
References: <127077@nixpkgs.nixlore.dev> <127077.patch.c37549677265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127077#discussion_r652823427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hwloc/default.nix b/pkgs/development/libraries/hwloc/default.nix
> @@ -7,16 +7,16 @@ assert x11Support -> libX11 != null && cairo != null;
> [...]
> -  inherit name;
> +  pname = "hwloc";
> +  inherit version;
>  
>    src = fetchurl {
> -    url = "https://www.open-mpi.org/software/hwloc/v${versmm}/downloads/${name}.tar.bz2";
> -    sha256 = "sha256-OSQh5p8mEgyKuV0VH+mJ8rS2nas8dzV0HE4KbX3l3mM=";
> +    url = "https://www.open-mpi.org/software/hwloc/v${versmm}/downloads/hwloc-${version}.tar.bz2";

```suggestion
    url = "https://www.open-mpi.org/software/hwloc/v${versions.majorMinor version}/downloads/hwloc-${version}.tar.bz2";
```
