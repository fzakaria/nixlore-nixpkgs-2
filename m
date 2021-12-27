From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latex: CJK font broken in Mac
Date: Mon, 27 Dec 2021 18:17:44 +0000
Message-ID: <152355.c1001687357@nixpkgs.nixlore.dev>
In-Reply-To: <152355@nixpkgs.nixlore.dev>
References: <152355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152355#issuecomment-1001687357
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me
```nix
with import <nixpkgs> {};
  
mkShell {
  FONTCONFIG_FILE = makeFontsConf {
    fontDirectories = [
      "/Library/Fonts"
      "/System/Library/Assets/com_apple_MobileAsset_Font5/b2d7b382c0fbaa5777103242eb048983c40fb807.asset/AssetData"
    ];
  };
}
```
```
nix-shell --run "xelatex test.tex"
```
Notice that the Asset path is the path to a downloadable Kaiti SC font (you can get it by downloading it in the Apple's "Font Book" application). You may need to run `fc-cache` before this works.
