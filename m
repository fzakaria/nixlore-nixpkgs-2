From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/privoxy: add https and settings options
Date: Wed, 03 Mar 2021 18:33:49 +0000
Message-ID: <115005.rc586680211@nixpkgs.nixlore.dev>
In-Reply-To: <115005.patch.2120f02960df@nixpkgs.nixlore.dev>
References: <115005@nixpkgs.nixlore.dev> <115005.patch.2120f02960df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115005#discussion_r586680211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/privoxy/default.nix b/pkgs/tools/networking/privoxy/default.nix
> @@ -13,14 +18,17 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ zlib pcre ];
> +  buildInputs = [ zlib pcre mbedtls brotli ];
>  
>    makeFlags = [ "STRIP="];
> +  configureFlags = [ "--with-mbedtls" "--with-brotli" ];
>  
>    postInstall = ''
>      rm -rf $out/var

```suggestion
    rm -r $out/var
```
