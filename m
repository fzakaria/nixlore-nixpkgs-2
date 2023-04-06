From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpg_query: also build shared library
Date: Thu, 06 Apr 2023 22:39:41 +0000
Message-ID: <222575.rc1160312305@nixpkgs.nixlore.dev>
In-Reply-To: <222575.patch.0c355fe2d173@nixpkgs.nixlore.dev>
References: <222575@nixpkgs.nixlore.dev> <222575.patch.0c355fe2d173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222575#discussion_r1160312305
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpg_query/default.nix b/pkgs/development/libraries/libpg_query/default.nix
> @@ -13,13 +13,20 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
>      install -Dm644 -t $out/lib libpg_query.a
>      install -Dm644 -t $out/include pg_query.h
> +  '' + lib.optionalString stdenv.isLinux ''
> +    install -Dm644 -t $out/lib libpg_query.so
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    install -Dm644 -t $out/lib libpg_query.dylib

Sorry for the delay. I think you can use:
```suggestion
    install -Dm644 -t $out/lib libpg_query${stdenv.hostPlatform.extensions.sharedLibrary}
```
Besides that, LGTM
