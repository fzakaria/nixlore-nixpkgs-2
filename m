From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Tue, 01 Sep 2020 05:17:49 +0000
Message-ID: <96180.rc480825265@nixpkgs.nixlore.dev>
In-Reply-To: <96180.rc480120485@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.rc480120485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r480825265
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -54,27 +70,24 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +  LIBCLANG_PATH = "${llvmPackages_10.libclang}/lib";
>  
> -  # Please check if this is still needed when updating.
> -  # Exlude tests for sequoia-store, they often error with 'Too many open files' Hydra.
> -  CARGO_TEST_ARGS = " --all --exclude sequoia-store";
> +  # Sometimes, tests fail on CI (ofborg) & hydra without this
> +  CARGO_TEST_ARGS = "--exclude sequoia-store";

:+1:.
