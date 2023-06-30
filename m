From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 21:41:28 +0000
Message-ID: <240433.rc1248303287@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1248131584@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1248131584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248303287
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +
> +        cctools = selfDarwin.cctools-port;
> +      });
> +
> +      llvmPackages = super.llvmPackages // (
> +        let
> +          tools = super.llvmPackages.tools.extend (_: _: {
> +            inherit (prevStage.llvmPackages) clang-unwrapped libclang libllvm llvm;

`self` and `super` have their usual meanings in an overlay, referring to the current stage’s package set. `prevStage` is the previous stage’s package set. The pattern in the bootstrap is to overlay some of the packages from the previous stage to use them to build the packages in the current stage.

In this particular case, the bootstrap is using the llvmPackages from the bootstrap tools to build the first set of packages in stage 1. If it didn’t do that, it would cause an infinite recursion (because nix would try to build the compiler, which needs a stdenv, which needs a compiler, etc).
