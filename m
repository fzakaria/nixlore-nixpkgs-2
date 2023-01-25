From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Wed, 25 Jan 2023 15:26:52 +0000
Message-ID: <212328.rc1086785597@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1086379378@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1086379378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1086785597
X-GitHub-Login: RossComputerGuy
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

According to #192447, that can cause issues. I don't want to change it until we know the `-j` actually causes more issues.
