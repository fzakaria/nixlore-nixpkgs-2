From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Tue, 16 Aug 2022 17:58:02 +0000
Message-ID: <186878.rc947089775@nixpkgs.nixlore.dev>
In-Reply-To: <186878.rc946749592@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.rc946749592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r947089775
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
> @@ -9,19 +9,23 @@ stdenv.mkDerivation rec {
> [...]
> +    [ ./libamplsolver-darwin.patch ];
>  
>    installPhase = ''
>      runHook preInstall
>      pushd sys.`uname -m`.`uname -s`
>      install -D -m 0644 *.h -t $out/include
> -    install -D -m 0644 *.so* -t $out/lib
> +    install -D -m 0644 *.${if stdenv.isLinux then "so" else "dylib"}* -t $out/lib

Update: works, but needs to remove the . before `${stdenv.hostPlatform.extensions.sharedLibrary}*`
