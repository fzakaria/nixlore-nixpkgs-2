From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Wed, 17 Nov 2021 19:27:05 +0000
Message-ID: <145714.rc751569163@nixpkgs.nixlore.dev>
In-Reply-To: <145714.rc751192759@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.rc751192759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r751569163
X-GitHub-Login: thiagokokada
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

> instead we should just add the flake-specific thing to the error-message in any case

I kinda prefer this option too, it is more consistent.

However the only issue I can see is that maybe this will promote Flakes and AFAIK our approach is to not divulge it yet since it is experimental. But maybe the ship sailed already (I think many `nixos-*` already has a `--flake` option that show regardless Flakes is enabled or not?).
