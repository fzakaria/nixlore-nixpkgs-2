From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:52:39 +0000
Message-ID: <104849.rc559748936@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.504efb93fd0c@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.504efb93fd0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559748936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/brotli/default.nix b/pkgs/tools/compression/brotli/default.nix
> @@ -22,8 +22,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sOeXNVsCaBSD9i82GRUDrkyreGeQ7qaJWjjy/uLL0/0=";
>    });
>  
> -  cmakeFlags = []
> -    ++ stdenv.lib.optional staticOnly "-DBUILD_SHARED_LIBS=OFF";
> +  cmakeFlags = stdenv.lib.optional staticOnly "-DBUILD_SHARED_LIBS=OFF";

```suggestion
  cmakeFlags = lib.optional staticOnly "-DBUILD_SHARED_LIBS=OFF";
```
