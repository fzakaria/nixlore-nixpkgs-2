From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for parallel build
Date: Mon, 17 Aug 2020 01:41:44 +0000
Message-ID: <95622.rc471192085@nixpkgs.nixlore.dev>
In-Reply-To: <95622.rc471164218@nixpkgs.nixlore.dev>
References: <95622@nixpkgs.nixlore.dev> <95622.rc471164218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95622#discussion_r471192085
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -208,7 +209,7 @@ stdenv.mkDerivation (args // {
>      ${stdenv.lib.optionalString (buildAndTestSubdir != null) "pushd ${buildAndTestSubdir}"}
>      runHook preCheck
>      echo "Running cargo test ${argstr} -- ''${checkFlags} ''${checkFlagsArray+''${checkFlagsArray[@]}}"
> -    cargo test ${argstr} -- ''${checkFlags} ''${checkFlagsArray+"''${checkFlagsArray[@]}"}
> +    cargo test ''${enableParallelBuilding:+-j $NIX_BUILD_CORES} ${argstr} -- ''${checkFlags} ''${checkFlagsArray+"''${checkFlagsArray[@]}"}

Sounds reasonable, fixed. Thanks!
