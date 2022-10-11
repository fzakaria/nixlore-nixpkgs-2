From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grass: fix build on aarch64-darwin
Date: Tue, 11 Oct 2022 00:12:08 +0000
Message-ID: <195173.rc991714810@nixpkgs.nixlore.dev>
In-Reply-To: <195173.patch.6f46852c6f40@nixpkgs.nixlore.dev>
References: <195173@nixpkgs.nixlore.dev> <195173.patch.6f46852c6f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195173#discussion_r991714810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -17,13 +17,11 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ (with python3Packages; [ python python-dateutil numpy ]
> -      ++ lib.optional stdenv.isDarwin wxPython_4_0
> -      ++ lib.optional stdenv.isLinux wxPython_4_1);
> +  readline ffmpeg netcdf geos postgresql libmysqlclient blas wxGTK32
> +  proj-datumgrid zstd wrapGAppsHook ]
> +    ++ lib.optionals stdenv.isLinux [ cairo pdal ]
> +    ++ lib.optionals stdenv.isDarwin [ libiconv ]
> +    ++ (with python3Packages; [ python python-dateutil numpy wxPython_4_1 ]);

```suggestion
    ++ (with python3Packages; [ python-dateutil numpy wxPython_4_1 ]);
```
