From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grass: fix build on aarch64-darwin
Date: Sat, 15 Oct 2022 14:07:27 +0000
Message-ID: <195173.rc996311094@nixpkgs.nixlore.dev>
In-Reply-To: <195173.patch.6f46852c6f40@nixpkgs.nixlore.dev>
References: <195173@nixpkgs.nixlore.dev> <195173.patch.6f46852c6f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195173#discussion_r996311094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -16,14 +16,13 @@ stdenv.mkDerivation rec {
> [...]
> -  libLAS proj-datumgrid zstd wrapGAppsHook ]
> -    ++ lib.optionals stdenv.isLinux [ cairo pdal wxGTK31 ]
> -    ++ lib.optional stdenv.isDarwin wxmac
> -    ++ (with python3Packages; [ python python-dateutil numpy ]
> -      ++ lib.optional stdenv.isDarwin wxPython_4_0
> -      ++ lib.optional stdenv.isLinux wxPython_4_1);
> +  buildInputs = [
> +    cairo flex bison zlib proj gdal libtiff libpng fftw sqlite

```suggestion
    cairo zlib proj gdal libtiff libpng fftw sqlite
```
Those go to nativeBuildInputs. Can we set ``strictDeps = true``?
