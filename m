From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsolv: Build without RPM dependency on darwin
Date: Sat, 31 Dec 2022 23:52:25 +0000
Message-ID: <205811.rc1059689258@nixpkgs.nixlore.dev>
In-Reply-To: <205811.patch.50b9e24d53fd@nixpkgs.nixlore.dev>
References: <205811@nixpkgs.nixlore.dev> <205811.patch.50b9e24d53fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205811#discussion_r1059689258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsolv/default.nix b/pkgs/development/libraries/libsolv/default.nix
> @@ -15,19 +18,21 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DENABLE_RPMDB_BYRPMHEADER=true"
> +    "-DENABLE_RPMMD=true"
> +  ] ;
>  
>    nativeBuildInputs = [ cmake ninja pkg-config ];
> -  buildInputs = [ zlib xz bzip2 zchunk zstd expat rpm db ];
> +  buildInputs = [ zlib xz bzip2 zchunk zstd expat db ]
> +                ++ lib.optionals ( withRpm ) [ rpm ];

```suggestion
    ++ lib.optional withRpm rpm;
```
