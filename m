From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nixos-rebuild-specialisations: Fix
Date: Sat, 10 Jun 2023 16:45:31 +0000
Message-ID: <237069.rc1225460793@nixpkgs.nixlore.dev>
In-Reply-To: <237069.patch.0c3f416096bd@nixpkgs.nixlore.dev>
References: <237069@nixpkgs.nixlore.dev> <237069.patch.0c3f416096bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237069#discussion_r1225460793
X-GitHub-Login: RaitoBezarius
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

Wouldn't this make the closure explode? :-(

I mean I dream of using this everywhere (while waiting for rebuildDependencyClosure which @JulienMalka is exploring).
