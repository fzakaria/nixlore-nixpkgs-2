From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Sat, 19 Nov 2022 16:31:04 +0000
Message-ID: <201485.rc1027112528@nixpkgs.nixlore.dev>
In-Reply-To: <201485.patch.176a7a316077@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev> <201485.patch.176a7a316077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#discussion_r1027112528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/clang/default.nix b/pkgs/development/compilers/llvm/14/clang/default.nix
> @@ -26,6 +26,9 @@ let
>  
>      buildInputs = [ libxml2 libllvm ];
>  
> +    # workaround https://github.com/NixOS/nixpkgs/issues/201254
> +    NIX_LDFLAGS = if stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU then "-lgcc" else null;

We should consider if adding an argument above like `{ withLibgcc ? stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU, ... }:` is better than putting these conditions inline in the body of derivations. This could make overriding LLVM easier and I think its self-documenting to have code in the form of `effect ? cause` rather than `if ${cause} then ${action} else null`.
