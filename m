From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax: fix build with musl
Date: Sat, 07 Jan 2023 19:28:27 +0000
Message-ID: <193195.rc1064038545@nixpkgs.nixlore.dev>
In-Reply-To: <193195.patch.1b9d8467be93@nixpkgs.nixlore.dev>
References: <193195@nixpkgs.nixlore.dev> <193195.patch.1b9d8467be93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193195#discussion_r1064038545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/pax/default.nix b/pkgs/tools/archivers/pax/default.nix
> @@ -9,7 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1p18nxijh323f4i1s2pg7pcr0557xljl5avv8ll5s9nfr34r5j0w";
>    };
>  
> -  buildInputs = lib.optional stdenv.isDarwin utmp;
> +  buildInputs =
> +    lib.optional stdenv.isDarwin utmp ++
> +    lib.optional stdenv.hostPlatform.isMusl musl-fts;

```suggestion
  buildInputs = lib.optional stdenv.isDarwin utmp
    ++ lib.optional stdenv.hostPlatform.isMusl musl-fts;
```
