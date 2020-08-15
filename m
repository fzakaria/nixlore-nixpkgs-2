From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Sat, 15 Aug 2020 05:55:14 +0000
Message-ID: <95450.rc470942624@nixpkgs.nixlore.dev>
In-Reply-To: <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev> <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#discussion_r470942624
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15413,6 +15413,14 @@ in
> [...]
>  
> +  vtk_9 = callPackage ../development/libraries/vtk/9.x.nix {
> +    inherit (darwin) libobjc;
> +    inherit (darwin.apple_sdk.libs) xpc;
> +    inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices DiskArbitration
> +                                          IOKit CFNetwork Security ApplicationServices
> +                                          CoreText IOSurface ImageIO OpenGL GLUT;
> +  };

I was thinking more of 
```suggestion
  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk/9.x.nix {
    inherit (darwin) libobjc;
    inherit (darwin.apple_sdk.libs) xpc;
    inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices DiskArbitration
                                          IOKit CFNetwork Security ApplicationServices
                                          CoreText IOSurface ImageIO OpenGL GLUT;
  };
```
