From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Sat, 15 Aug 2020 00:02:49 +0000
Message-ID: <95450.rc470910255@nixpkgs.nixlore.dev>
In-Reply-To: <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev> <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#discussion_r470910255
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ libtiff ]
> +    ++ optionals (qtLib != null) (with qtLib; [ qtbase qtx11extras qttools ])
> +    ++ optionals stdenv.isLinux [ libGLU libGL libX11 xorgproto libXt ]
> +    ++ optionals stdenv.isDarwin [ xpc Cocoa CoreServices DiskArbitration IOKit
> +                                   CFNetwork Security ApplicationServices CoreText
> +                                   IOSurface ImageIO OpenGL GLUT ]

if more than one item is listed, please use many lines
```suggestion
  buildInputs = [ libtiff ]
    ++ optionals (qtLib != null) (with qtLib; [ qtbase qtx11extras qttools ])
    ++ optionals stdenv.isLinux [
      libGLU
      libGL
      libX11
      xorgproto
      libXt
    ] ++ optionals stdenv.isDarwin [
      xpc
      Cocoa
      CoreServices
      DiskArbitration
      IOKit
      CFNetwork
      Security
      ApplicationServices
      CoreText
      IOSurface
      ImageIO
      OpenGL
      GLUT
    ]
```
