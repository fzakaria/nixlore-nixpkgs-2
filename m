From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix darwin build of unar
Date: Wed, 10 Nov 2021 21:29:20 +0000
Message-ID: <145368.c965760339@nixpkgs.nixlore.dev>
In-Reply-To: <145368@nixpkgs.nixlore.dev>
References: <145368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145368#issuecomment-965760339
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada Here is a tip: you can check compiler flags by passing `NIX_DEBUG=6;` to `mkDerivation`

It does seem to be passing it, but linker still tries to link with `libarclite_macosx.a`.

I also tried this. Same thing:

```diff
diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
index 9c3eedb8ffe..2d15b11208b 100644
--- a/pkgs/tools/archivers/unar/default.nix
+++ b/pkgs/tools/archivers/unar/default.nix
@@ -52,13 +52,12 @@ stdenv.mkDerivation rec {
     lib.optionals stdenv.isLinux [ gnustep.make ] ++
     lib.optionals stdenv.isDarwin [ xcbuildHook ];

-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [ "-fno-objc-arc" ];
-
   buildPhase =
     if stdenv.isDarwin then ''
       for target in XADMaster unrar lsar; do
         xcodebuild -target "$target" -project "./XADMaster.xcodeproj" \
-          -configuration Release SYMROOT=build MACOSX_DEPLOYMENT_TARGET=10.12
+          -configuration Release SYMROOT=build MACOSX_DEPLOYMENT_TARGET=10.12 \
+          -OTHER_CFLAGS="-fno-objc-arc"
       done
     '' else ''
       make -f Makefile.linux
```
