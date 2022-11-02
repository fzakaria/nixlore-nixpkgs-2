From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 02 Nov 2022 22:01:38 +0000
Message-ID: <176950.rc1012334575@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1012244792@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1012244792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1012334575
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

I don't think so. It looks rather like a string with directories/files in it:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/tests.nix#L15
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/nix-prefetch-git#L51
