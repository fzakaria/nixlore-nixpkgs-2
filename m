From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] llvmPackages_13.libcxx: fix darwin build
Date: Fri, 26 Nov 2021 17:47:56 +0000
Message-ID: <147514.rc757645484@nixpkgs.nixlore.dev>
In-Reply-To: <147514.patch.24f63486608c@nixpkgs.nixlore.dev>
References: <147514@nixpkgs.nixlore.dev> <147514.patch.24f63486608c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147514#discussion_r757645484
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12558,6 +12558,8 @@ with pkgs;
>      targetLlvmLibraries = targetPackages.llvmPackages_13.libraries;
>    } // lib.optionalAttrs (stdenv.hostPlatform.isi686 && buildPackages.stdenv.cc.isGNU) {
>      stdenv = gcc7Stdenv;
> +  } // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    inherit (llvmPackages_11) stdenv;

This change isn't present in the original PR. It is necessary here because the Darwin stdenv in `staging-21.11` uses LLVM 7, which refuses to compile libcxx from LLVM 13.
