From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sat, 30 Sep 2023 10:24:42 +0000
Message-ID: <257780.rc1341941695@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1340477902@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1340477902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1341941695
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

> The `_x` is omitted.

I don't understand what you mean.

The example in the link you gave me (https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) with their example has `json-c_0_9` and `json-c_0_11`.

If you mean `blender_3x`, personally I think that's confusing, given previously blender has versions like `2.93`, and blender uses these to indicate API breaking changes (major and minor versions).
