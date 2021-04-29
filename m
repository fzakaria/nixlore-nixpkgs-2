From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: fix windows compilation
Date: Thu, 29 Apr 2021 23:50:46 +0000
Message-ID: <120912.rc623497587@nixpkgs.nixlore.dev>
In-Reply-To: <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
References: <120912@nixpkgs.nixlore.dev> <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120912#discussion_r623497587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
> @@ -24,6 +24,6 @@ stdenv.mkDerivation {
>      description = "Open, royalty-free, highly versatile audio codec";
>      license = lib.licenses.bsd3;
>      homepage = "https://www.opus-codec.org/";
> -    platforms = platforms.unix;
> +    platforms = with platforms; unix ++ windows;

```suggestion
    platforms = platforms.all;
```
