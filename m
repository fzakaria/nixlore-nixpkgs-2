From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Sun, 30 Jan 2022 15:23:22 +0000
Message-ID: <145714.rc795202298@nixpkgs.nixlore.dev>
In-Reply-To: <145714.r867135006@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.r867135006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r795202298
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
> +     pure-eval mode.
> +
> +     Type: inPureEvalMode :: bool
> +  */
> +  inPureEvalMode = ! builtins ? currentSystem;

While I still think this function to be useful, maybe it is better to introduce this in another PR since it is not used by anything right now :thinking: ?
