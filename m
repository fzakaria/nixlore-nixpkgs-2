From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 21:56:37 +0000
Message-ID: <209870.rc1093773187@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093773187
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -18,6 +18,7 @@
>  , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
>  , buildPackages ? {}
>  , libcxx ? null
> +, useCcForLibs ? isClang || (cc.passthru.enableExternalBootstrap or false)

What does `useCcForLibs` try to do? A comment would help.
