From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 16 Oct 2020 02:04:34 +0000
Message-ID: <95542.rc505982099@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc505950264@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc505950264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r505982099
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -183,9 +202,11 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // {
>        "CXX_${rust.toRustTarget stdenv.buildPlatform}"="${cxxForBuild}" \
>        "CC_${rust.toRustTarget stdenv.hostPlatform}"="${ccForHost}" \
>        "CXX_${rust.toRustTarget stdenv.hostPlatform}"="${cxxForHost}" \
> -      cargo build -j $NIX_BUILD_CORES \
> +        ${stdenv.lib.optionalString

Fixed!
