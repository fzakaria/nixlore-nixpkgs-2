From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sun, 20 Aug 2023 21:39:47 +0000
Message-ID: <249243.rc1299438734@nixpkgs.nixlore.dev>
In-Reply-To: <249243.rc1299363586@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.rc1299363586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1299438734
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -323,6 +323,7 @@ checkConfigError 'The option .* is used but not defined' config.foo ./freeform-l
>  checkConfigOutput '^"24"$' config.foo ./freeform-lazyAttrsOf.nix ./freeform-unstr-dep-str.nix ./define-value-string.nix
>  # submodules in freeformTypes should have their locations annotated
>  checkConfigOutput '/freeform-submodules.nix"$' config.fooDeclarations.0 ./freeform-submodules.nix
> +checkConfigOutput '/freeform-submodules.nix"$' config.fooDeclarationsLoc.0.file ./freeform-submodules.nix

I wrote a bunch of tests that don't do this, but the funny submodules things cannot be avoided since they need to call a function; I do want to check they work because idk why not.
