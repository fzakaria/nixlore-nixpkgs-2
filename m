From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Thu, 12 May 2022 15:48:33 +0000
Message-ID: <171959.rc871548359@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r871548359
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -227,15 +255,33 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  postBuild = lib.optionalString (doInstallCheck && cudaSupport) ''
> +    for file in ./*/arrow-{cuda,flight}-test ./*/plasma-*-tests; do
> +      addOpenGLRunpath "$file"
> +    done
> +
> +    for file in ./*/arrow-flight-internals-test; do
> +      ${patchelf}/bin/patchelf --add-rpath "${cudaStubs}" "$file"

Why do `*/arrow-{cuda,flight}-test ...` tests receive the `/run/opengl-driver-lib` and `arrow-flight-internals-test` receive the stubs? Also maybe just `export LD_LIBRARY_PATH=$cudaStubs` in `installCheckPhase`?
