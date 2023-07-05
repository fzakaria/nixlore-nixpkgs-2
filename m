From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Wed, 05 Jul 2023 14:19:29 +0000
Message-ID: <241698.rc1253184188@nixpkgs.nixlore.dev>
In-Reply-To: <241698.patch.93c163ffda1f@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev> <241698.patch.93c163ffda1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#discussion_r1253184188
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
> @@ -11,9 +10,36 @@
> [...]
> -, pre-commit
> +, stdenvNoCC
> +, writeText
> +, pkgs
>  }:
>  
> +let
> +  originalFetchFromGitHub = import (pkgs.path + "/pkgs/build-support/fetchgithub/default.nix") { inherit lib; fetchgit = pkgs.fetchgit; fetchzip = pkgs.fetchzip; };

`fetchFromGitHub` does not leave the `.git` folder intact in `/nix/store`, and pre-commit needs to see the remote repo as a repo, not just a folder, so this is my attempt to recreate it.  It doesn't work (and needs a rename).  I'll spend some time with the nixpkgs manual and hopefully fix this soon.
