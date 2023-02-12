From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 17:49:54 +0000
Message-ID: <209870.rc1103847303@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093802708@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093802708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103847303
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/external-bootstrap.nix b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +    (pkg: pkg.overrideAttrs (previousAttrs: lib.optionalAttrs ((!langC) || langJit || enableLibGccOutput) {
> +      # This is a separate phase because gcc assembles its phase scripts
> +      # in bash instead of nix (we should fix that).
> +      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postPostInstallPhase" ];
> +      postPostInstallPhase = lib.optionalString langJit ''
> +        # this is to keep clang happy
> +        mv $out/lib/gcc/${stdenv.targetPlatform.config}/${version}/* $out/lib/gcc/

This is sort of embarrassing: I no longer remember why this block is there.  The only thing which uses `libgccjit` is `emacs`, and `emacs` doesn't use clang.

I have removed this block in 62ae62358e659a2cc49a91cd559607a551356b0d
