From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kabeljau: init at 1.0.1
Date: Sat, 16 Apr 2022 17:52:54 +0000
Message-ID: <168930.rc851654849@nixpkgs.nixlore.dev>
In-Reply-To: <168930.rc851652159@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev> <168930.rc851652159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930#discussion_r851654849
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitea, bash, dialog, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kabeljau";
> +  version = "unstable-2022-04-16";

Because there are only so many maintainers and if you update this someone has to review it.

There are minor increases in cost like evaluation time increase, git repo size increase, more things to build on Hydra, more things to cache in cache.nixos.org
This may be minor for each program (especially something more light weight like a script) but if there are hundreds and hundreds it adds up.

In no way do I wish to diminish or disparage your project, it looks fun, but not everything is suited to nixpkgs, thats why idea of the NUR exists
The NUR or a flake is still a very easy way to install a package.
