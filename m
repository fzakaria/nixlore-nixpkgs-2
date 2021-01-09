From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submodule refactor
Date: Sat, 09 Jan 2021 11:29:16 +0000
Message-ID: <108833.rc554386828@nixpkgs.nixlore.dev>
In-Reply-To: <108833.patch.e1aa9a8ab5e3@nixpkgs.nixlore.dev>
References: <108833@nixpkgs.nixlore.dev> <108833.patch.e1aa9a8ab5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108833#discussion_r554386828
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

 - `n` is now unused.
 - Usually an extra `imports` indirection doesn't matter, but some error messages print a path through the import graph. Those will be a bit harder to understand after this change

So it doesn't seem to be purely refactoring.

In all fairness those messages aren't great, but this change is a small step back.

Perhaps we could revisit those error messages and make them report an imports "trace" with actual file/line/column positions.
