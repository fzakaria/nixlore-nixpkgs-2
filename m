From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Tue, 29 Jun 2021 23:37:50 +0000
Message-ID: <109461.rc661032068@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558430605@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558430605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r661032068
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -43,23 +43,18 @@ stdenv.mkDerivation rec {
> [...]
> 
>    patchPhase = ''
>      patch -p1 < ${./plugin-search-dirs.patch}
>      substituteInPlace ./Makefile \
> -      --replace 'CXX = clang' "" \
> -      --replace 'LD = clang++' 'LD = $(CXX)' \
> -      --replace 'CXX = gcc' "" \
> -      --replace 'LD = gcc' 'LD = $(CXX)' \

This change broke compilation on darwin (see https://github.com/NixOS/nixpkgs/pull/112950/commits/5bf5284c21af27cdd870137cf76428f3e0b78a1b) or maybe it was already broken by an earlier change, I did not bisect that far. But if I re-add `--replace 'CXX = clang' "" \`, it compiles again. Why was this removed? Can I add it back? Should I only add this one line since that seems to be all that is needed? Should I make this a conditional that only adds this line on dariwn? I tested adding the line on NixOS and there were no changes in the output except for a different hash.
