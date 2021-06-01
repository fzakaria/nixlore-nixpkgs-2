From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mindforger: remove use of deprecated QtWebKit
Date: Tue, 01 Jun 2021 05:27:57 +0000
Message-ID: <122476.rc642791017@nixpkgs.nixlore.dev>
In-Reply-To: <122476.patch.48f22f432d5c@nixpkgs.nixlore.dev>
References: <122476@nixpkgs.nixlore.dev> <122476.patch.48f22f432d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122476#discussion_r642791017
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -18,18 +18,18 @@ mkDerivation rec {
> [...]
>    nativeBuildInputs = [ qmake wrapGAppsHook ] ;
> -  buildInputs = [ qtbase qtwebkit cmark-gfm ] ;
> +  buildInputs = [ qtbase qtwebengine cmark-gfm  ] ;
>  
>    doCheck = true;
>  
> -  patches = [ ./build.patch ] ;
> +  patches = [ ./paths.patch ./webengine.patch ] ;

```suggestion
  patches = [
    ./paths.patch
    (fetchpatch {
      url = "https://github.com/dvorka/mindforger/commit/9e4febbecb56c54d52909966712920560116f736.diff";
      sha256 = "sha256-HYKRGVDiWC+7TyxaO3FdVXcPfaNFgqn04RvDRwvaJkY=";
    })
  ];
```
