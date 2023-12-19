From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Tue, 19 Dec 2023 16:08:01 +0000
Message-ID: <257780.rc1431630573@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1431630573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,255 +1,47 @@
> [...]
> +        inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
> +
> +        # LLVM 11 crashes when compiling GHOST_SystemCocoa.mm
> +        stdenv = if stdenv.isDarwin then llvmPackages_10.stdenv else stdenv;
> +
> +        # TODO Consider following https://vfxplatform.com/ for dependency tracking
> +        # Like "VFX_RefCY": "2024", which outlines python 3.11, qt 6.5+ etc
> +        pythonPackages = python310Packages;

```suggestion
        python3Packages = python310Packages;
```
lets make it clear that we are not using python2 here
