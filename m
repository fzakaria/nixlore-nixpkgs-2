From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Wed, 23 Nov 2022 18:50:39 +0000
Message-ID: <201485.rc1030783635@nixpkgs.nixlore.dev>
In-Reply-To: <201485.rc1027112528@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev> <201485.rc1027112528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#discussion_r1030783635
X-GitHub-Login: avdv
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

Since this is just an ugly workaround, I would prefer to keep this as ugly as possible. :grimacing:
