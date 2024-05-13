From: "jcfj" <jcfj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EmptyEpsilon 2021.06.23 -> 2023.06.17
Date: Mon, 13 May 2024 12:26:26 +0000
Message-ID: <255481.rc1598386271@nixpkgs.nixlore.dev>
In-Reply-To: <255481.patch.f62db777b622@nixpkgs.nixlore.dev>
References: <255481@nixpkgs.nixlore.dev> <255481.patch.f62db777b622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255481#discussion_r1598386271
X-GitHub-Login: jcfj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/empty-epsilon/default.nix b/pkgs/games/empty-epsilon/default.nix
> @@ -61,30 +56,23 @@ stdenv.mkDerivation {
> [...]
>      "-DCPACK_PACKAGE_VERSION_MAJOR=${major}"
>      "-DCPACK_PACKAGE_VERSION_MINOR=${minor}"
>      "-DCPACK_PACKAGE_VERSION_PATCH=${patch.emptyepsilon}"
> +    "-DFETCHCONTENT_SOURCE_DIR_BASIS=${basis-universal}"
> +    "-DFETCHCONTENT_SOURCE_DIR_MESHOPTIMIZER=${meshoptimizer.src}"
> +    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
> +    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
> +    "-G Ninja"

A bit late for comments, but anyway: if you add ninja to `nativeBuildInputs` (where it belongs), it'll automatically set `-GNinja`.
