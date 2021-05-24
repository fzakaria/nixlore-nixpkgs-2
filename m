From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: fix libc++ header path
Date: Mon, 24 May 2021 12:49:59 +0000
Message-ID: <124246.rc637921184@nixpkgs.nixlore.dev>
In-Reply-To: <124246.rc637871477@nixpkgs.nixlore.dev>
References: <124246@nixpkgs.nixlore.dev> <124246.rc637871477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124246#discussion_r637921184
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccls/default.nix b/pkgs/development/tools/misc/ccls/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>      # We need to tell ccls where to find the standard library headers.
>  
>      standard_library_includes="\\\"-isystem\\\", \\\"${lib.getDev stdenv.cc.libc}/include\\\""
> -    standard_library_includes+=", \\\"-isystem\\\", \\\"${llvmPackages.libcxx}/include/c++/v1\\\""
> +    standard_library_includes+=", \\\"-isystem\\\", \\\"${lib.getDev llvmPackages.libcxx}/include/c++/v1\\\""

Ok, I've changed the wrapper to read the libc-cflags and libcxx-cxxflags files instead.
