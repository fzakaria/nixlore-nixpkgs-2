From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: fix cross-compile to windows
Date: Thu, 22 Apr 2021 00:32:40 +0000
Message-ID: <120076.rc617982023@nixpkgs.nixlore.dev>
In-Reply-To: <120076.patch.897c8e6982de@nixpkgs.nixlore.dev>
References: <120076@nixpkgs.nixlore.dev> <120076.patch.897c8e6982de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120076#discussion_r617982023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -14,26 +16,27 @@ stdenv.mkDerivation rec {
> [...]
> +  outputs = [ "out" ] ++ lib.optional withConplay "conplay";
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = lib.optional withConplay makeWrapper;
>  
> -  buildInputs = [ perl ] ++ lib.optional (!stdenv.isDarwin) alsaLib;
> +  buildInputs = lib.optional withConplay perl ++
> +                lib.optional (!stdenv.isDarwin && !stdenv.targetPlatform.isWindows) alsaLib;

```suggestion
  buildInputs = lib.optionals withConplay [ perl ] 
    ++ lib.optionals (!stdenv.isDarwin && !stdenv.targetPlatform.isWindows) [ alsaLib ];
```
