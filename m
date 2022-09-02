From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:24:40 +0000
Message-ID: <188272.rc961298215@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958457324@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958457324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961298215
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/generic.nix b/pkgs/development/tools/gomod2nix/generic.nix
> @@ -0,0 +1,45 @@
> [...]
> +, callPackage
> +, go
> +, lib
> +, makeWrapper
> +, installShellFiles
> +, fetchFromGitHub
> +, buildGoApplication ? (callPackage ./builder { }).buildGoApplication
> +, mkGoEnv ? (callPackage ./builder { }).buildGoApplication

I've reworked it and just accepted the duplication and possible divergence in expressions between upstream and nixpkgs instead of trying to maximally share.

The code is much cleaner this way and I'm now using the regular callPackage mechanics which is way more obvious at a glance than this mess.
