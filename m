From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Thu, 03 Nov 2022 10:18:21 +0000
Message-ID: <176950.rc1012715277@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1012244792@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1012244792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1012715277
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,32 +1,62 @@
> [...]
> +{ lib, fetchgit, fetchzip }:
>  
>  # gitlab example
>  { owner, repo, rev, protocol ? "https", domain ? "gitlab.com", name ? "source", group ? null
> -, fetchSubmodules ? false, leaveDotGit ? false, deepClone ? false
> +, fetchSubmodules ? false, leaveDotGit ? false
> +, deepClone ? false, forceFetchGit ? false
> +, sparseCheckout ? ""

In principle I agree, but it would require a (breaking) change in [fetchgit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix#L18), [fetchFromGitHub](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L6), [documentation](https://nixos.org/manual/nixpkgs/stable/#fetchgit), and in some nixpkgs (although not so many and quite simple cases):

```console
$ git grep -l sparseCheckout
doc/builders/fetchers.chapter.md
pkgs/applications/misc/nerd-font-patcher/default.nix
pkgs/build-support/fetchgit/builder.sh
pkgs/build-support/fetchgit/default.nix
pkgs/build-support/fetchgit/nix-prefetch-git
pkgs/build-support/fetchgit/tests.nix
pkgs/build-support/fetchgithub/default.nix
pkgs/build-support/fetchgitlab/default.nix
pkgs/data/fonts/noto-fonts/default.nix
pkgs/data/icons/beauty-line-icon-theme/default.nix
pkgs/data/misc/colemak-dh/default.nix
pkgs/games/itch/default.nix
```
