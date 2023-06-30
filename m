From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 17:51:14 +0000
Message-ID: <240433.rc1248131584@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248131584
X-GitHub-Login: tjni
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

Perhaps similarly, I currently don't know how to understand the difference between `super.llvmPackages` and `prevStage.llvmPackages`.
