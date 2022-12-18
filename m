From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: add apply and callWith
Date: Sun, 18 Dec 2022 16:45:52 +0000
Message-ID: <206619.rc1051631600@nixpkgs.nixlore.dev>
In-Reply-To: <206619.rc1051501197@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev> <206619.rc1051501197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619#discussion_r1051631600
X-GitHub-Login: alex-ameen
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

Sounds good. I'll rewod them to be `auto` arguments.
