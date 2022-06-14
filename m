From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submodule refactor
Date: Tue, 14 Jun 2022 09:44:18 +0000
Message-ID: <108833.rc896608572@nixpkgs.nixlore.dev>
In-Reply-To: <108833.rc554386828@nixpkgs.nixlore.dev>
References: <108833@nixpkgs.nixlore.dev> <108833.rc554386828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108833#discussion_r896608572
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -467,15 +467,10 @@ rec {
> [...]
>          allModules = defs: modules ++ imap1 (n: { value, file }:
> -          if isAttrs value || isFunction value then
> -            # Annotate the value with the location of its definition for better error messages
> -            coerce (lib.modules.unifyModuleSyntax file "${toString file}-${toString n}") value
> -          else value
> +          if isAttrs value && shorthandOnlyDefinesConfig
> +          then { _file = file; config = value; }
> +          else { _file = file; imports = [ value ]; }

Boy was I wrong.

This seems to be a solution to the same problem that https://github.com/NixOS/nixpkgs/pull/177157 solves.

> * `n` is now unused.

`n` was a technicality of a previous solution for adding `_file`. Nothing more, nothing less.

> Usually an extra imports indirection doesn't matter, but some error messages print a path through the import graph.

I don't think these occur frequently, and if they do they're a problem that can be solved separately. Adding more `_file`, like this code does, may prevent such messages in the first place.

------

off-topic section :turtle: 

> So it doesn't seem to be purely refactoring.

Picking nits...

> Perhaps we could revisit those error messages and make them report an imports "trace" with actual file/line/column positions.

Something with `unsafeGetAttrPos` seems like a better path for improving location reporting.
