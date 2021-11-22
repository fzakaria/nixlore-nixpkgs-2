From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Mon, 22 Nov 2021 16:17:32 +0000
Message-ID: <145714.rc754433593@nixpkgs.nixlore.dev>
In-Reply-To: <145714@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r754433593
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -205,6 +205,13 @@ rec {
>    */
>    inNixShell = builtins.getEnv "IN_NIX_SHELL" != "";
>  
> +  /* Determine whether the function is being called from inside pure-eval mode
> +     by seeing whether `builtins` contains `currentSystem`. If not, we must be in
> +     pure-eval mode. This also implies we are in a Flake.

Pure evaluation mode doesn't imply flakes, though that's arguably not that common:
```
$ nix-instantiate --eval --pure-eval -E 'builtins ? currentSystem'
false
```
