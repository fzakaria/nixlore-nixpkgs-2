From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for parallel build
Date: Mon, 17 Aug 2020 06:44:03 +0000
Message-ID: <95622.rc471261506@nixpkgs.nixlore.dev>
In-Reply-To: <95622.rc471256111@nixpkgs.nixlore.dev>
References: <95622@nixpkgs.nixlore.dev> <95622.rc471256111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95622#discussion_r471261506
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -181,7 +181,7 @@ stdenv.mkDerivation (args // {
>        "CXX_${rust.toRustTarget stdenv.buildPlatform}"="${cxxForBuild}" \
>        "CC_${rust.toRustTarget stdenv.hostPlatform}"="${ccForHost}" \
>        "CXX_${rust.toRustTarget stdenv.hostPlatform}"="${cxxForHost}" \
> -      cargo build \
> +      cargo build -j $NIX_BUILD_CORES \

We should respect `NIX_BUILD_CORES` but will setting `enableParallelBuilding = false` be useful in individual rust packages?
