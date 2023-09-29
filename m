From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 29 Sep 2023 05:52:29 +0000
Message-ID: <257780.rc1340925667@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1340477902@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1340477902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1340925667
X-GitHub-Login: the-furry-hubofeverything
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

So `blender_3_x`, `blender-hip_3_x`?
