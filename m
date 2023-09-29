From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 29 Sep 2023 16:30:41 +0000
Message-ID: <257780.rc1341580442@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1340477902@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1340477902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1341580442
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30874,15 +30874,15 @@ with pkgs;
> [...]
> -    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
> -  };
> +  # Backwards compatibiility
> +  blender = blenderPackages.latest; 
> +  blender-hip = blenderPackages-hip.latest;
>  
> -  blender-with-packages = callPackage ../applications/misc/blender/wrapper.nix { };
> +  blenderPackages = callPackage ../applications/misc/blender { };

The `_x` is omitted.
