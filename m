From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Lisp team as maintainers of Lisp packages
Date: Wed, 05 Apr 2023 17:49:17 +0000
Message-ID: <224842.rc1158833837@nixpkgs.nixlore.dev>
In-Reply-To: <224842.rc1158828676@nixpkgs.nixlore.dev>
References: <224842@nixpkgs.nixlore.dev> <224842.rc1158828676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224842#discussion_r1158833837
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
> @@ -222,6 +222,7 @@ let
>        patches = [];
>        propagatedBuildInputs = args.propagatedBuildInputs or []
>            ++ lispLibs ++ javaLibs ++ nativeLibs;
> +      meta = (args.meta or {}) // { maintainers = lib.teams.lisp.members; };

Currently nyxt doesn't have this problem, because it's made from a separate `mkDerivation` call, and uses `sbclPackages.nyxt` only as a "source". Stumpwm does have this problem, because it comes directly from `sbclPackages`, but there we could use `overrideAttrs` to change `meta.maintainers`.

Or, we could set it in the script that generates `imported.nix`,
