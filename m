From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Wed, 17 Nov 2021 12:28:23 +0000
Message-ID: <145714.rc751192759@nixpkgs.nixlore.dev>
In-Reply-To: <145714@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r751192759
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

Is it guaranteed that this check will be correct from now on? For context of what I'm talking about, please read the discussion in https://github.com/NixOS/nix/pull/5301 (tl;dr one could assume previously that `builtins ? getFlake` is sufficient to check if the experimental feature is enabled, now it throws an eval-error, but *exists*. So I'd be careful with these kinds of assumptions in general).

also cc @edolstra whom I discussed this with back then.
