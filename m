From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.11.0 -> 1.12.4
Date: Tue, 21 Mar 2023 21:43:56 +0000
Message-ID: <218157.rc1144019679@nixpkgs.nixlore.dev>
In-Reply-To: <218157.rc1144014918@nixpkgs.nixlore.dev>
References: <218157@nixpkgs.nixlore.dev> <218157.rc1144014918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218157#discussion_r1144019679
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -85,17 +89,20 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out/bin; cp katago $out/bin;
> -  '' + lib.optionalString enableCuda ''
> +  '' + lib.optionalString (backend == "cuda") ''
>      wrapProgram $out/bin/katago \
>        --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"
> +  '' + lib.optionalString (backend == "tensorrt") ''
> +      wrapProgram $out/bin/katago \
> +        --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"

Good catch.  This was slightly different at some point when I was testing things, and I never noticed that they became the same.
