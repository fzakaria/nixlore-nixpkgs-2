From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Mon, 02 Oct 2023 13:31:43 +0000
Message-ID: <257780.rc1342699376@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1342699376
X-GitHub-Login: pennae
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

this is a bad pattern for implementation details of nix: `inherit (x) a b ...;` is *synatically* expanded to `a = x.a; b = x.b; ...`, so with an expensive `x` (like here) eval time can suffer greatly. it would be preferrable to do what nix does with `nixVersions`: eval the entire set once, recurse into it once, and explicitly grab a few of its members for the top-level as well. (we'd grab `blender` and `blender-lts`, leaving the explicitly versioned variants in `blenderVersions` only. the `-hip` variants we'd keep *only* in blenderVersions, but that's an opinion)
