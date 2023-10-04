From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php.buildComposerProject: warn about outdated vendorHash
Date: Wed, 04 Oct 2023 12:02:00 +0000
Message-ID: <258985.rc1345681528@nixpkgs.nixlore.dev>
In-Reply-To: <258985.patch.86eed3487c5c@nixpkgs.nixlore.dev>
References: <258985@nixpkgs.nixlore.dev> <258985.patch.86eed3487c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258985#discussion_r1345681528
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

I think `diffutils` is enough, what's the reason to use `buildPackages` here ? (`nixpkgs/pkgs/build-support/node/build-npm-package/hooks/default.nix`)
