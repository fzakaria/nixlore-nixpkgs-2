From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support setting test-threads
Date: Thu, 10 Sep 2020 02:31:41 +0000
Message-ID: <97603.rc486026325@nixpkgs.nixlore.dev>
In-Reply-To: <97603.patch.e4c71e6c6c76@nixpkgs.nixlore.dev>
References: <97603@nixpkgs.nixlore.dev> <97603.patch.e4c71e6c6c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97603#discussion_r486026325
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -204,11 +205,12 @@ stdenv.mkDerivation (args // {
>  
>    checkPhase = args.checkPhase or (let
>      argstr = "${stdenv.lib.optionalString (checkType == "release") "--release"} --target ${rustTarget} --frozen";
> +    threads = if singleTestThread == false then "$NIX_BUILD_CORES" else "1";

not super relevant, but this can also be written as `if singleTestThread then "1" else "$NIX_BUILD_CORES"`
