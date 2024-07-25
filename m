From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 09:43:40 +0000
Message-ID: <234651.rc1691157994@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1691157994
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,171 @@ rec {
> [...]
> +    # Argument set adapter, a function in the form `finalAttrs: args: { ... }`
> +    # which turns the argument set of the result build helper into that for the
> +    # base build helper.
> +    # This acts as the implementation detail of the result build helper.
> +    adaptArgs:
> +    mirrorFunctionArgs
> +      # Make the __functionArgs looks like one from a build helper accepting plain attribute set.
> +      (adaptArgs { })

Does not compose well.

There are three build helpers for Emacs lisp packages: [melpaBuild], [elpaBuild] and [trivialBuild].  These three build helpers all share one base build helper: [genericBuild].

```nix
let
  genericBuild = adaptMkDerivation stdenv.mkDerivation (finalAttrs: { ... }@args: { ... })
in
melpaBuild = adaptMkDerivation genericBuild (finalAttrs: { ... }@args: { ... })
```

Use `melpaBuild` as an example.  It receives arguments of its own like `files` and arguments of `genericBuild` like `packageRequires`.  So ideally `functionArgs melpaBuild` should contains these two kinds of arguments.

[melpaBuild]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/build-support/melpa.nix
[elpaBuild]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/build-support/elpa.nix
[trivialBuild]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/build-support/trivial.nix
[genericBuild]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/build-support/generic.nix
