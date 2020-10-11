From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wxPython: fix build on darwin
Date: Sun, 11 Oct 2020 08:36:26 +0000
Message-ID: <99586.rc502884705@nixpkgs.nixlore.dev>
In-Reply-To: <99586.patch.3382ea4aca69@nixpkgs.nixlore.dev>
References: <99586@nixpkgs.nixlore.dev> <99586.patch.3382ea4aca69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99586#discussion_r502884705
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
> @@ -37,7 +53,9 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ pkgconfig ]
>      ++ (lib.optionals (!stdenv.isDarwin) [ wxGTK libX11 ])
> -    ++ (lib.optionals stdenv.isDarwin [ wxmac darwin.apple_sdk.frameworks.Cocoa ]);
> +    ++ (lib.optionals stdenv.isDarwin ([ wxmac ] ++ darwinFrameworks));
> +
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin (builtins.map (f: "-F${f}/Library/Frameworks") darwinFrameworks);

```suggestion
  buildInputs = []
    ++ lib.optionals (!stdenv.isDarwin) [ wxGTK.gtk ]
    ++ lib.optionals stdenv.isDarwin [
      Cocoa Carbon CoreServices DiskArbitration IOKit CFNetwork Security
      ApplicationServices CoreText CoreGraphics ImageIO AudioToolbox OpenGL
    ]
    ++ lib.optional openglSupport pyopengl;
```

This happens automatically for build inputs.
