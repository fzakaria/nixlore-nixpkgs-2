From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Fri, 10 Mar 2023 19:02:27 +0000
Message-ID: <218870.rc1132772646@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1132625190@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1132625190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1132772646
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
> @@ -1,129 +1,116 @@
> [...]
> +{ pkgs, lib, fetchFromGitHub, llvmPackages_15
> +# For packages
> +, asdf_3_3
> +, commonLispPackagesFor
> +, lispWithPackages
> +, build-asdf-system
> +, spec ? { faslExt = "fasp"; program = "clasp"; flags = []; asdf = asdf_3_3; }
> +, packageOverrides ? (self: super: {})

You just need `passthru`, right? so something like `wrapLisp= p: p // (passthruFor p)` applied to the package as made by `mkDerivation` should work?
