From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:32:10 +0000
Message-ID: <209870.rc1093800720@nixpkgs.nixlore.dev>
In-Reply-To: <209870.r1279925010@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.r1279925010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093800720
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/external-bootstrap.nix b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
> @@ -0,0 +1,166 @@
> [...]
> +    }))
> +
> +    (pkg: pkg.overrideAttrs (previousAttrs: lib.optionalAttrs ((!langC) || langJit || enableLibGccOutput) {
> +      # This is a separate phase because gcc assembles its phase scripts
> +      # in bash instead of nix (we should fix that).
> +      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postPostInstallPhase" ];
> +      postPostInstallPhase = lib.optionalString langJit ''
> +        # this is to keep clang happy

As in the libgccjit is linked by clang into users? Or when `libgccjit` is built by clang?
