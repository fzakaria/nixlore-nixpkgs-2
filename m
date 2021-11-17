From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Wed, 17 Nov 2021 16:22:53 +0000
Message-ID: <145714.rc751408948@nixpkgs.nixlore.dev>
In-Reply-To: <145714.rc751192759@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.rc751192759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r751408948
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -205,6 +205,13 @@ rec {
> [...]
>  
> +  /* Determine whether the function is being called from inside pure-eval mode
> +     by seeing whether `builtins` contains `currentSystem`. If not, we must be in
> +     pure-eval mode. This also implies we are in a Flake.
> +
> +     Type: inPureEvalMode :: bool
> +  */
> +  inPureEvalMode = ! builtins ? currentSystem;

It's my view that `builtins.inFlake` or `builtins.inPureEvalMode` should exist and be a primop, having looked at some of the Nix code. I would not know how to implement it, but it's the only way to guarantee that these things will continue working.
