From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Wed, 17 Nov 2021 20:29:30 +0000
Message-ID: <145714.rc751612085@nixpkgs.nixlore.dev>
In-Reply-To: <145714.rc751192759@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.rc751192759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r751612085
X-GitHub-Login: Ma27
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

> However the only issue I can see is that maybe this will promote Flakes and AFAIK our approach is to not divulge it yet since it is experimental. But maybe the ship sailed already (I think many nixos-* already has a --flake option that show regardless Flakes is enabled or not?).

Hydra has flakes support, nixos-rebuild & other stuff as well, so this shouldn't be a big deal.
