From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 06 Oct 2023 11:38:01 +0000
Message-ID: <257780.rc1348608303@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1342699376@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1342699376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1348608303
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30874,15 +30874,23 @@ with pkgs;
> [...]
>    bleachbit = callPackage ../applications/misc/bleachbit { };
>  
> -  blender = callPackage  ../applications/misc/blender {
> -    # LLVM 11 crashes when compiling GHOST_SystemCocoa.mm
> -    stdenv = if stdenv.isDarwin then llvmPackages_10.stdenv else stdenv;
> -    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
> -  };
> +  inherit (recurseIntoAttrs (callPackage ../applications/misc/blender { }))

Fixed with `blenderVersions`, I hope.
