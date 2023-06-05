From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 05 Jun 2023 03:22:48 +0000
Message-ID: <234651.rc1217410103@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209278101@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209278101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1217410103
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

I tried to add those special arguments to `finalAttrs`, but that greatly increase the complexity of the code and makes behavior surprising (the specified result will be different from what is got through `finalAttrs` by design).

A better way would be to encourage passing all the arguments. When all the arguments are passed, they will all be available inside `finalAttrs`, and we could then switch to the overlay-based workflow specification (from the current, build-helper-based one).
