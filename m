From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fzf-fish: 9.3 -> 9.7
Date: Mon, 03 Apr 2023 12:39:17 +0000
Message-ID: <224441.rc1155906978@nixpkgs.nixlore.dev>
In-Reply-To: <224441.patch.f95d6c4cc2db@nixpkgs.nixlore.dev>
References: <224441@nixpkgs.nixlore.dev> <224441.patch.f95d6c4cc2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224441#discussion_r1155906978
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
> @@ -1,31 +1,35 @@
> -{ lib, stdenv, buildFishPlugin, fetchFromGitHub, fd, fzf, util-linux, clownfish, fishtape_3 }:
> -
> +{ lib, stdenv, pkgs, buildFishPlugin, fetchFromGitHub, fd, util-linux, procps, clownfish, fishtape_3, }:
> +let
> +  # buildFishPlugin calls fishPlugins.fzf without inherit
> +  inherit (pkgs) fzf;

I had some trouble understanding this comment.
This might be clearer:

```suggestion
  # we want `pkgs.zfs`, not `fishPlugins.fzf`
  inherit (pkgs) fzf;
```
