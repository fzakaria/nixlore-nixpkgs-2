From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: add apply and callWith
Date: Sun, 18 Dec 2022 00:10:17 +0000
Message-ID: <206619.rc1051501197@nixpkgs.nixlore.dev>
In-Reply-To: <206619.patch.8c3b2d503d57@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev> <206619.patch.8c3b2d503d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619#discussion_r1051501197
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -296,4 +296,32 @@ rec {
> [...]
> +  in f ( builtins.intersectAttrs ( lib.functionArgs f ) args );
> +
> +
> +  /* Non-overridable form of `callPackageWith'.
> +     In the example below, the "thunk" attr `z' is ignored, `y' uses the "thunk"
> +     value, and the "thunk" `x' is ignored in favor of the explicit `x = 3'.
> +
> +     nix-repl> thunk = lib.callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y )

I would avoid calling this a thunk, because it takes arguments.
(Also because we have thunks in the language implementation, which are not observable in the language. That'd be confusing.)
