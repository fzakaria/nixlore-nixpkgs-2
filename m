From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: fix cross-compilation
Date: Fri, 15 Sep 2023 07:13:08 +0000
Message-ID: <255212.rc1326893192@nixpkgs.nixlore.dev>
In-Reply-To: <255212.rc1326871427@nixpkgs.nixlore.dev>
References: <255212@nixpkgs.nixlore.dev> <255212.rc1326871427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255212#discussion_r1326893192
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
> @@ -34,12 +34,18 @@ stdenv.mkDerivation rec {
> [...]
> +    fi
> +  '';
> +
>    cmakeFlags = [
>      "-DSPDLOG_BUILD_SHARED=${if staticBuild then "OFF" else "ON"}"
>      "-DSPDLOG_BUILD_STATIC=${if staticBuild then "ON" else "OFF"}"
>      "-DSPDLOG_BUILD_EXAMPLE=OFF"
>      "-DSPDLOG_BUILD_BENCH=OFF"

Use `finalAttrs.finalPackage.doCheck` to reuse the mkDerivation logic
