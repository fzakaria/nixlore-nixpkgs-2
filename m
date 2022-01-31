From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Mon, 31 Jan 2022 05:17:17 +0000
Message-ID: <145714.rc795348682@nixpkgs.nixlore.dev>
In-Reply-To: <145714.rc795202298@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.rc795202298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r795348682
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
> +     pure-eval mode.
> +
> +     Type: inPureEvalMode :: bool
> +  */
> +  inPureEvalMode = ! builtins ? currentSystem;

I've done that here. https://github.com/NixOS/nixpkgs/pull/157480, I have also rebased this PR to remove this commit, as well as removing all of the conflation in the initial commit.
