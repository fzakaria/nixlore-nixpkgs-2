From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: explicitly specify build platform to avoid WSL autodetection shenanigans
Date: Sat, 15 Apr 2023 12:19:36 +0000
Message-ID: <226242.rc1167486917@nixpkgs.nixlore.dev>
In-Reply-To: <226242.patch.2e07e19dbd8c@nixpkgs.nixlore.dev>
References: <226242@nixpkgs.nixlore.dev> <226242.patch.2e07e19dbd8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226242#discussion_r1167486917
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/13.nix b/pkgs/development/compilers/openjdk/13.nix
> @@ -74,6 +74,10 @@ let
>        "--with-zlib=system"
>        "--with-lcms=system"
>        "--with-stdc++lib=dynamic"
> +
> +      # JDK's build-system attempts to specifically detect
> +      # and special-case WSL1, and we don't want it to do that
> +      "--build=${stdenv.buildPlatform.config}"

how about instead setting `configurePlatforms = [ "build" "host" ];` which will add `--build` and `--host`  and is the default when cross-compiling
