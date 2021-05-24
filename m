From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: fix libc++ header path
Date: Mon, 24 May 2021 11:20:51 +0000
Message-ID: <124246.rc637874163@nixpkgs.nixlore.dev>
In-Reply-To: <124246.rc637871477@nixpkgs.nixlore.dev>
References: <124246@nixpkgs.nixlore.dev> <124246.rc637871477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124246#discussion_r637874163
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

Your comment on the other PR is that you don't like it and would like to see something more precise, so I'm not sure what you're suggesting.  Should we read the compiler flags from `${clang}/nix-support/libcxx-cxxflags` instead?
