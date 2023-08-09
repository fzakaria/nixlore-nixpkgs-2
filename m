From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 19:39:03 +0000
Message-ID: <243619.rc1289112561@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288342186@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288342186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1289112561
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -400,7 +432,8 @@ stdenv.mkDerivation (rec {
>        guibou
>      ] ++ lib.teams.haskell.members;
>      timeout = 24 * 3600;
> -    inherit (ghc.meta) license platforms;
> +    platforms = lib.platforms.all;

Ideally, I think we'd want a way of recursively checking that the entire closure supports the build platform and isn't marked broken. I'm not aware of an existing function to check that.

Perhaps it'd be easier to give users the option to override `writeShellApplication` to disable the usage of ShellCheck.

If we still want to automatically choose whether to use it or not, how about this?

1. Check if ShellCheck is marked broken.
2. Check if the GHC used for ShellCheck is marked broken or unavailable.
3. Check if the boot GHC used is marked broken or unavailable (repeat until we get to a pre-compiled GHC).

It's not general enough to be usable on everything in Nixpkgs, but it should at the very least prevent a regression here.
