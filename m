From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't use python3Minimal where it is not required
Date: Wed, 20 Dec 2023 14:46:15 +0000
Message-ID: <254773.rc1432807956@nixpkgs.nixlore.dev>
In-Reply-To: <254773.patch.e2702f5aee1b@nixpkgs.nixlore.dev>
References: <254773@nixpkgs.nixlore.dev> <254773.patch.e2702f5aee1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254773#discussion_r1432807956
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/default.nix b/pkgs/tools/nix/nixos-render-docs/default.nix
> @@ -1,15 +1,11 @@
> [...]
>  }:
>  
>  let
> -  # python3Minimal can't be overridden with packages on Darwin, due to a missing framework.
> -  # Instead of modifying stdenv, we take the easy way out, since most people on Darwin will
> -  # just be hacking on the Nixpkgs manual (which also uses make-options-doc).
> -  python = ((if stdenv.isDarwin then python3 else python3Minimal).override {
> +  python = (python3.override {

In nixos/tests/installer.nix you removed the `.override { self=python; includeSiteCustomize = true; }` part, but not here. Any reason why?
