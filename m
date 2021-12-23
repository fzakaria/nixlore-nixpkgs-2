From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 23 Dec 2021 18:15:55 +0000
Message-ID: <119942.rc774721401@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r774721401
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -175,6 +175,37 @@ The NixOS tests are available as `nixosTests` in parameters of derivations. For
> [...]
> +relying on non-local definitions, even in the presence of `overrideAttrs`. This
> +means `(mypkg.overrideAttrs f).tests` will behave as expected, as long as the
> +definition of `tests` does not rely on the original `mypkg` or overrides it in
> +all places.
> +
> +```nix
> +# my-package/default.nix
> +{ stdenv, callPackage, ... }:

I think you should drop the `...` here and in the next file. It doesn't matter and has no usage. It would just confuse newcomers. In particular those have nothing to do with the feature that is being described here.
