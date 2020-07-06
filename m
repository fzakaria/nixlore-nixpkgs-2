From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: doHaddockInterfaces
Date: Mon, 06 Jul 2020 14:06:57 +0000
Message-ID: <91557.rc450244995@nixpkgs.nixlore.dev>
In-Reply-To: <91557.patch.361ef35ff0d7@nixpkgs.nixlore.dev>
References: <91557@nixpkgs.nixlore.dev> <91557.patch.361ef35ff0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91557#discussion_r450244995
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -53,7 +53,7 @@ in
>  , maintainers ? []
>  , doCoverage ? false
>  , doHaddock ? !(ghc.isHaLVM or false)
> -, doHaddockInterfaces ? true
> +, doHaddockInterfaces ? stdenv.lib.versionAtLeast ghc.version "8.12"

What does ghc-8.12.x have to do with this PR?
