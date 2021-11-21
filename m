From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 03:21:09 +0000
Message-ID: <146831.rc753741189@nixpkgs.nixlore.dev>
In-Reply-To: <146831.rc753737359@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev> <146831.rc753737359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#discussion_r753741189
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
> @@ -34,17 +47,16 @@ in mkDerivation {
>      "TOOLS=1"
>      "USE_LIBSDL=1"
>    ]
> -  ++ lib.optionals stdenv.cc.isClang [ "CC=clang" "CXX=clang++" ]
> -  ;
> +  ++ lib.optionals stdenv.cc.isClang [ "CC=clang" "CXX=clang++" ];

Oh never mind, I think I see the issue. qt5's internal mkDerivation uses clang5 for some reason. Should be as simple as this:

```diff
--- a/pkgs/misc/emulators/mame/default.nix
+++ b/pkgs/misc/emulators/mame/default.nix
@@ -33,7 +33,7 @@ let
 
   dest = "$out/opt/mame";
 in
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "mame";
   version = "0.237";
 
```
