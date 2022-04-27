From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimetic: fix build with gcc 11
Date: Wed, 27 Apr 2022 15:29:41 +0000
Message-ID: <170499.rc859942778@nixpkgs.nixlore.dev>
In-Reply-To: <170499.patch.f64344a07c70@nixpkgs.nixlore.dev>
References: <170499@nixpkgs.nixlore.dev> <170499.patch.f64344a07c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170499#discussion_r859942778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mimetic/default.nix b/pkgs/development/libraries/mimetic/default.nix
> @@ -11,7 +11,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ cutee ];
>  
> -  patches = lib.optional stdenv.isAarch64 ./narrowing.patch;
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Fix build failure with GCC-11
    (fetchpatch {
```
