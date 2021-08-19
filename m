From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Thu, 19 Aug 2021 15:08:10 +0000
Message-ID: <122562.rc692201925@nixpkgs.nixlore.dev>
In-Reply-To: <122562.rc692189430@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.rc692189430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r692201925
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flitter/default.nix b/pkgs/tools/misc/flitter/default.nix
> @@ -0,0 +1,53 @@
> +{ lib
> +, ocamlPackages
> +, fetchFromGitHub
> +, makeWrapper
> +, python3
> +}:
> +
> +ocamlPackages.buildDunePackage rec {

in ocaml-packages.nix callPackage is different: it can pass ocaml dependencies and buildDunePackage. all-packages.nix's callPackage only passes top-level packages, so it's either this or an extra argument to callPackage, but I think this is better
