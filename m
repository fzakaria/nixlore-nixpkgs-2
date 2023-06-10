From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nixos-rebuild-specialisations: Fix
Date: Sat, 10 Jun 2023 16:51:56 +0000
Message-ID: <237069.rc1225463807@nixpkgs.nixlore.dev>
In-Reply-To: <237069.rc1225460793@nixpkgs.nixlore.dev>
References: <237069@nixpkgs.nixlore.dev> <237069.rc1225460793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237069#discussion_r1225463807
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-specialisations.nix b/nixos/tests/nixos-rebuild-specialisations.nix
> @@ -14,22 +14,11 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> -        libxml2.bin
> -        libxslt.bin
> -        python3Minimal
> -        shared-mime-info
> -        stdenv
> -        sudo
> -        xorg.lndir
> +      system.includeBuildDependencies = true;

So realistically I think our priorities should be

1. maintainable tests
2. working tests
3. fast tests

This PR doesn't make (3) harder, because it's easy enough to find tests that do `includeBuildDependencies = true`.
Meanwhile it fixes (1) and (2).
