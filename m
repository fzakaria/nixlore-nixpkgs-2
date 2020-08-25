From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Tue, 25 Aug 2020 16:39:36 +0000
Message-ID: <96180.rc476586650@nixpkgs.nixlore.dev>
In-Reply-To: <96180.rc476423740@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.rc476423740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r476586650
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -54,27 +69,24 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +  LIBCLANG_PATH = "${llvmPackages_10.libclang}/lib";
>  
> -  # Please check if this is still needed when updating.
> -  # Exlude tests for sequoia-store, they often error with 'Too many open files' Hydra.
> -  CARGO_TEST_ARGS = " --all --exclude sequoia-store";
> +  # tests fail on CI / hydra without this

Sure :+1:. FYI I had a successful build on my machine where ofborg's build failed, when this flag wasn't there.
