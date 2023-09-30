From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: reenable pytest-xdist
Date: Sat, 30 Sep 2023 00:26:33 +0000
Message-ID: <258122.rc1341869238@nixpkgs.nixlore.dev>
In-Reply-To: <258122.patch.bfd5c2606aa9@nixpkgs.nixlore.dev>
References: <258122@nixpkgs.nixlore.dev> <258122.patch.bfd5c2606aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258122#discussion_r1341869238
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -61,13 +62,18 @@ buildPythonPackage rec {
> [...]
> +  dontUsePytestXdist = true;
> +
>    # NOTE: Don't run the tests in the expiremental directory as they require flax
>    # which creates a circular dependency. See https://discourse.nixos.org/t/how-to-nix-ify-python-packages-with-circular-dependencies/14648/2.
>    # Not a big deal, this is how the JAX docs suggest running the test suite
>    # anyhow.
>    pytestFlagsArray = [
> +    "--numprocesses=3"

Based on your [comment](https://github.com/NixOS/nixpkgs/issues/258089#issuecomment-1741587229) earlier, this will require a peak memory usage of 15G. We need to keep the memory usage low enough to run the build and test suite on a GH Actions free runner for nixpkgs-upkeep. Unfortunately those runners have 7G of memory. So we'll have to go lower -- what's the peak memory usage of `"--numprocesses=2"`?
