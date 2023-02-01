From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:34:14 +0000
Message-ID: <209870.rc1093802708@nixpkgs.nixlore.dev>
In-Reply-To: <209870.r1279925010@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.r1279925010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093802708
X-GitHub-Login: trofi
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

What files do you move here? `gcc` embeds search paths in libraries in it's spec files and pulls them in based on target. My worry is that in some cases gcc at beast will stop finding the files and at worst will start pulling it in from other locations passed by -L / -B parameters in our wrappers. What prevents int from happening?
