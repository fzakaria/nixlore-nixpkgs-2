From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 19:22:09 +0000
Message-ID: <212328.rc1085810389@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085654001@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085654001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085810389
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +
> +  ## TODO: add more builds and possibly better cross-compiling
> +  buildPhase = ''
> +    cd $out/lib/flutter/$runtimeMode
> +    export TERM=dumb
> +
> +    echo "Building flatc"
> +    ninja flatc -j$NIX_BUILD_CORES

aah, found the problem

`ninja -j$NIX_BUILD_CORES` works as expected
but each clang uses multiple cores, so the cpu load is higher

so this should be `ninja -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES` to limit jobs and load
