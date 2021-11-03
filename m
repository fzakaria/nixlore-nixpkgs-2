From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 13:12:23 +0000
Message-ID: <144253.rc741921733@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc741907923@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc741907923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r741921733
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/cppe/default.nix b/pkgs/development/libraries/science/chemistry/cppe/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, lib, fetchFromGitHub, cmake
> +, python3, enablePython ? false
> +}:
> +
> +let
> +  pythonWP = python3.withPackages (p: with p; [

Changed in favour of passing all python packages directly, unfortunately still producing conflicts, see [here](https://github.com/NixOS/nixpkgs/pull/144253#discussion_r741921129)
