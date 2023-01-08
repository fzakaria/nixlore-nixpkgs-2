From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sun, 08 Jan 2023 10:54:15 +0000
Message-ID: <209536.rc1064121570@nixpkgs.nixlore.dev>
In-Reply-To: <209536.rc1064118248@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev> <209536.rc1064118248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#discussion_r1064121570
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15036,6 +15044,13 @@ with pkgs;
>      targetLlvm = targetPackages.llvmPackages_14.llvm or llvmPackages_14.llvm;
>    }));
>  
> +  llvmPackages_15 = recurseIntoAttrs (callPackage ../development/compilers/llvm/15 ({
> +    inherit (stdenvAdapters) overrideCC;
> +    buildLlvmTools = buildPackages.llvmPackages_15.tools;
> +    targetLlvmLibraries = targetPackages.llvmPackages_15.libraries or llvmPackages_15.libraries;
> +    stdenv = llvmPackages_13.stdenv;

They dropped support for clang12 and I tested on macos so stdenv is llvm)
Let me find the line with this info
