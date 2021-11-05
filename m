From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc32c: fix tests on darwin
Date: Fri, 05 Nov 2021 01:10:13 +0000
Message-ID: <144683.rc743327488@nixpkgs.nixlore.dev>
In-Reply-To: <144683.patch.3da7e765cd44@nixpkgs.nixlore.dev>
References: <144683@nixpkgs.nixlore.dev> <144683.patch.3da7e765cd44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144683#discussion_r743327488
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crc32c/default.nix b/pkgs/development/libraries/crc32c/default.nix
> @@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
>      "-DCRC32C_BUILD_BENCHMARKS=0"
>      "-DCRC32C_USE_GLOG=0"
>      "-DBUILD_SHARED_LIBS=${if staticOnly then "0" else "1"}"
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF" # for tests

Why not set this only if `stdenv.isDarwin` :thinking: ?
