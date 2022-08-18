From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-hip: add blender with hip support
Date: Thu, 18 Aug 2022 14:23:50 +0000
Message-ID: <187241.rc949206116@nixpkgs.nixlore.dev>
In-Reply-To: <187241.patch.f891e5eb9a8c@nixpkgs.nixlore.dev>
References: <187241@nixpkgs.nixlore.dev> <187241.patch.f891e5eb9a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187241#discussion_r949206116
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26234,6 +26234,13 @@ with pkgs;
> [...]
>    blender-with-packages = callPackage ../applications/misc/blender/wrapper.nix {};
>  
> +  blender-hip = callPackage  ../applications/misc/blender {
> +    # LLVM 11 crashes when compiling GHOST_SystemCocoa.mm
> +    stdenv = if stdenv.isDarwin then llvmPackages_10.stdenv else stdenv;
> +    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
> +    hipSupport = true;
> +  };

```suggestion
  blender-hip = blender.override { hipSupport = true; }
```
