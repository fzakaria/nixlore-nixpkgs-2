From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] llvmPackages_git: fix darwin build
Date: Sun, 28 Nov 2021 08:26:28 +0000
Message-ID: <147669.rc757860749@nixpkgs.nixlore.dev>
In-Reply-To: <147669.patch.be75c5ae33ac@nixpkgs.nixlore.dev>
References: <147669@nixpkgs.nixlore.dev> <147669.patch.be75c5ae33ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147669#discussion_r757860749
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1225,11 +1225,13 @@ mapAliases ({
> [...]
> +  llvmPackages_git = recurseIntoAttrs (callPackage ../development/compilers/llvm/git ({
>      inherit (stdenvAdapters) overrideCC;
>      buildLlvmTools = buildPackages.llvmPackages_git.tools;
>      targetLlvmLibraries = targetPackages.llvmPackages_git.libraries;
> -  });
> +  } // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    inherit (llvmPackages_11) stdenv;
> +  }));

This change isn't present in the PR for staging. It is necessary here because the Darwin stdenv in staging-21.11 uses LLVM 7, which refuses to compile libcxx from LLVM 14.
