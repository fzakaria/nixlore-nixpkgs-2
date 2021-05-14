From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Allow the linker to be chosen independently
Date: Fri, 14 May 2021 20:11:03 +0000
Message-ID: <122778.rc632770803@nixpkgs.nixlore.dev>
In-Reply-To: <122778.patch.18c38f8aee73@nixpkgs.nixlore.dev>
References: <122778@nixpkgs.nixlore.dev> <122778.patch.18c38f8aee73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122778#discussion_r632770803
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -98,16 +98,22 @@ let
> [...]
>    # rustPackages_1_45 -> LLVM 10, rustPackages -> LLVM 11
> -  llvmPackages = if stdenv.isDarwin
> -                 then buildPackages.llvmPackages
> -                 else if lib.versionAtLeast rustc.llvm.version "11"
> -                      then buildPackages.llvmPackages_11
> -                      else buildPackages.llvmPackages_10;
> +  llvmPackages0 =
> +    /**/ if stdenv.isDarwin

What's the point of the `/**/` here?
