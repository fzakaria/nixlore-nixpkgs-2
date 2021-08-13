From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 2 -> 8, overhaul tests
Date: Fri, 13 Aug 2021 23:50:54 +0000
Message-ID: <133556.rc688829891@nixpkgs.nixlore.dev>
In-Reply-To: <133556.patch.dca4f328194d@nixpkgs.nixlore.dev>
References: <133556@nixpkgs.nixlore.dev> <133556.patch.dca4f328194d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133556#discussion_r688829891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene-hardened-malloc/default.nix b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
> @@ -19,28 +28,52 @@ stdenv.mkDerivation rec {
> [...]
> -    make
> +      # reuse the projects tests to cover use with LD_PRELOAD. we have
> +      # to convince the test programs to build as though they're naive
> +      # standalone executables. this includes disabling tests for
> +      # malloc_object_size, which doesn't make sense to use via LD_PRELOAD.
> +      buildPhase = ''
> +        pushd test/simple-memory-corruption
> +        make LDLIBS= LDFLAGS=-Wl,--unresolved-symbols=ignore-all CXXFLAGS=-lstdc++

This is missing -j$NIX_BUILD_CORES
