From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 11:57:40 +0000
Message-ID: <121407.rc624682678@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624680504@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624680504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624682678
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,209 @@
> +/*
> +  To debug this expression you can use `hydra-eval-jobs` from
> +  `pkgs.hydra-unstable` which prints the jobset description
> +  to `stdout`:
> +
> +  $ hydra-eval-jobs -I . pkgs/top-level/release-haskell.nix
> +*/
> +{ supportedSystems ? [ "x86_64-linux" ] }:

This is like this for historical reasons. Since haskell packages get built on `aarch64-linux` and `x86_64-darwin` in the main jobsets as well, I think we can enable it here as well. I just want to poke the infra team if it's okay.
