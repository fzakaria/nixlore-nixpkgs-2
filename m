From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 24 Dec 2022 01:57:50 +0000
Message-ID: <198825.rc1056713661@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027039255@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027039255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1056713661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pytest
> +  ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    NIX_HARDENING_ENABLE="" NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -fPIC" \
> +      pytest -k "not test_cli_permissions"

> How do you know that nothing runs in postCheck?

I look at the source code of the hook and that it does not add anything there https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh#L59-L74

> How do you know nothing will run in postCheck in the future?

You don't but if we ever add something there it will be carefully be considered. It is unlikely because it wouldn't run when checkPhase is overwritten. I could imagine adding some cleanup for pytestCheckHook there in the future if we ever need it. Nothing you need to worry about.

> This is more fragile for roughly 0 benefits because in this instance it's trivial to run pytest manually.

It is not fragile at all. A lot of packages use it and it is proven to make python maintenance easier by not modifying pytest invocations in packages.

> Right now it would be leaking environment to an unknown amount of other hooks.

We are not compiling anything after checkPhase so that is not a problem.

> FWIW installPhase and fixupPhase both run after checkPhase.

that is true for mkDerivation but [mkPythonPackages maps checkPhase to installCheckPhase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L197) so [only distPhase is run afterwards](https://github.com/NixOS/nixpkgs/blob/192e7bbb9240d8ceac534dd3b6ead7aa175dc3ce/doc/stdenv/stdenv.chapter.md#variables-affecting-phase-control-variables-affecting-phase-control)
