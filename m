From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Tue, 31 May 2022 10:23:08 +0000
Message-ID: <173498.rc885467033@nixpkgs.nixlore.dev>
In-Reply-To: <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev> <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885467033
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/libcxxabi/default.nix b/pkgs/development/compilers/llvm/13/libcxxabi/default.nix
> @@ -2,9 +2,14 @@
> [...]
>  , withLibunwind ? !stdenv.isDarwin && !stdenv.isFreeBSD && !stdenv.hostPlatform.isWasm
> -}:
> +}: let
> +  # lld doesn't support unresolved references on Windows https://github.com/llvm/llvm-project/issues/55245
> +  semi-static = enableShared && stdenv.hostPlatform.isWindows && stdenv.cc.bintools.isLld;
>  
> -stdenv.mkDerivation rec {
> +  enableShared' = enableShared && !semi-static;

Maybe onlyEnableShared is clearer?
