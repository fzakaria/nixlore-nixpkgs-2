From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sat, 04 Dec 2021 05:34:35 +0000
Message-ID: <148550.rc762388943@nixpkgs.nixlore.dev>
In-Reply-To: <148550.rc762388616@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.rc762388616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r762388943
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24220,6 +24220,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
>    };
>  
> +  blender_2_9 = callPackage  ../applications/misc/blender/2.9.nix {

> Is there a reason to keep blender 2.x? If 3.0 builds on darwin, we can just remove 2.x

Blender 3.0 removed support for OpenCL rendering, which i bet many of the amd gpu users would miss.
