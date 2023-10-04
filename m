From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php.buildComposerProject: warn about outdated vendorHash
Date: Wed, 04 Oct 2023 12:13:04 +0000
Message-ID: <258985.rc1345696127@nixpkgs.nixlore.dev>
In-Reply-To: <258985.rc1345681528@nixpkgs.nixlore.dev>
References: <258985@nixpkgs.nixlore.dev> <258985.rc1345681528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258985#discussion_r1345696127
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/default.nix b/pkgs/build-support/php/hooks/default.nix
> @@ -1,9 +1,11 @@
> [...]
> +{ lib
> +, makeSetupHook
>  , jq
>  , moreutils
>  , makeBinaryWrapper
>  , php
>  , cacert
> +, buildPackages

Explained on Matrix that `buildPackages` need to be used here. Because:

> usually the nativeBuildInputs and buildInputs do some fancy splicing magic to select the correct version of a package
> but since we are not using stdenv.mkDerivation and nativeBuildInputs here, it should be specified from buildPackages
