From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Wed, 17 Nov 2021 16:32:08 +0000
Message-ID: <145714.rc751417617@nixpkgs.nixlore.dev>
In-Reply-To: <145714.rc751192759@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.rc751192759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r751417617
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

Perhaps I'm not realizing that we're thinking the same, but let me put it in a slightly different way to be sure: `inFlake`/`inPureEvalMode` should be a primop *if* it exists.

I mean, I'm not sure if that's desirable (@edolstra raised concerns about these hacks in the PR I linked above already), so this is something to be discussed in `NixOS/nix` IMHO.

IIRC you have a global variable called `evalSettings` in `libexpr` and can access it via `evalSettings.pureEval`.

Regarding this PR: I'm :-1: on adding `inPureEvalMode`, instead we should just add the flake-specific thing to the error-message in any case for two reasons:
* We're doing it already for several other cases without checking which actually applies
* People may learn about `--impure` "on the fly" even if they don't use flakes yet. What I mean is, I think a list of all possible fixes is actually a good thing.
