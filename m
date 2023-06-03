From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 03 Jun 2023 01:11:08 +0000
Message-ID: <234651.rc1215080740@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209278101@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209278101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1215080740
X-GitHub-Login: ShamrockLee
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

Now the arguments after applying the `modifier` function is also considered.

IMO, the `finalAttrs` is meant to be the final state of the attributes passing to the base builder (`mkDerivation`). That's how user could access `finalAttrs.finalPackage` and other goodies. If we just want to get the input argument set manually, the user could just `lib.fix` the function themselves.

Input arguments that doesn't mean to be passed to the base builder are subject to special care, and should never enter the recursion. Those not-to-pass arguments are also the reason why builder overlays are not drop-in replacement of current builders.
