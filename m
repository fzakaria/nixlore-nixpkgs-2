From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: handle typeless options in mergeModules
Date: Wed, 26 Jul 2023 10:53:48 +0000
Message-ID: <245271.rc1274784703@nixpkgs.nixlore.dev>
In-Reply-To: <245271.patch.9c35f44999b3@nixpkgs.nixlore.dev>
References: <245271@nixpkgs.nixlore.dev> <245271.patch.9c35f44999b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245271#discussion_r1274784703
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -365,6 +365,9 @@ checkConfigError \
>    config.set \
>    ./declare-set.nix ./declare-enable-nested.nix
> 
> +# Check that that merging of option collisions doesn't depend on type being set
> +checkConfigError 'The option .group..*would be a parent of the following options, but its type .<no description>. does not support nested options.\n - option.s. with prefix .group.enable..*' config.group.enable ./merge-typeless-option.nix

This [appears not to match](https://gist.github.com/GrahamcOfBorg/3d3844076360b06bbe8c81a05b578a2a), against

``
error: The option `group' in module `/build/lib/tests/modules/merge-typeless-option.nix' would be a parent of the following options, but its type `<no description>' does not support nested options.
        - option(s) with prefix `group.enable' in module `/build/lib/tests/modules/merge-typeless-option.nix'
``

Maybe it's because of the whitespace before `-`?
