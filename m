From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.warn: Add NIX_ABORT_ON_WARN for call traces
Date: Wed, 06 Oct 2021 21:27:03 +0000
Message-ID: <140763.rc723688379@nixpkgs.nixlore.dev>
In-Reply-To: <140763.patch.c9b7cc79e6ce@nixpkgs.nixlore.dev>
References: <140763@nixpkgs.nixlore.dev> <140763.patch.c9b7cc79e6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140763#discussion_r723688379
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -303,7 +303,25 @@ rec {
>    # TODO: figure out a clever way to integrate location information from
>    # something like __unsafeGetAttrPos.
>  
> -  warn = msg: builtins.trace "[1;31mwarning: ${msg}[0m";
> +  /*
> +    Print a warning before returning the second argument. This function behaves
> +    like `builtins.trace`.

It doesn't behave exactly like `builtins.trace`, because this function requires a string, whereas `builtins.trace` works with arbitrary things to trace.
