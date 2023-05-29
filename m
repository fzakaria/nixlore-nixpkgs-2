From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 12:39:06 +0000
Message-ID: <234651.rc1209278101@nixpkgs.nixlore.dev>
In-Reply-To: <234651.r1449421826@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.r1449421826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209278101
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +```nix
> +{ lib
> +, stdenv
> +}:
> +
> +lib.extendRecursiveBuilder stdenv.mkDerivation [ ] (finalAttrs:
> +

It's worth noting that `finalAttrs` contains the final arguments to `mkDerivation` attrs, and not the final arguments to the function you're constructing.
