From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:06:59 +0000
Message-ID: <188272.rc958457324@nixpkgs.nixlore.dev>
In-Reply-To: <188272.r1090277095@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.r1090277095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958457324
X-GitHub-Login: SuperSandro2000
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

This is not really a great interface. It often causes lots of confusion if a typo is done in the variable names and things just do not work. Could we refactor this to be less error prone?
