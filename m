From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Wed, 25 Jan 2023 09:15:37 +0000
Message-ID: <212328.rc1086379378@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1086379378
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,399 @@
> [...]
> +          local buildCores=1
> +
> +          if [ "''${enableParallelBuilding-1}" ]; then
> +            buildCores="$NIX_BUILD_CORES"
> +          fi
> +
> +          local flagsArray=(
> +            -j$buildCores

add `-l$buildCores` to limit cpu load
this is actually a bug in pkgs/development/tools/build-managers/ninja/setup-hook.sh
