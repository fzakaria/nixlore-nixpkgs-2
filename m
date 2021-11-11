From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix darwin build of unar
Date: Thu, 11 Nov 2021 00:07:08 +0000
Message-ID: <145368.c965860233@nixpkgs.nixlore.dev>
In-Reply-To: <145368@nixpkgs.nixlore.dev>
References: <145368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145368#issuecomment-965860233
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works here:
```diff
diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
index b55a0704949..36b12627f52 100644
--- a/pkgs/tools/archivers/unar/default.nix
+++ b/pkgs/tools/archivers/unar/default.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation rec {
     if stdenv.isDarwin then ''
       substituteInPlace "./XADMaster.xcodeproj/project.pbxproj" \
         --replace "libstdc++.6.dylib" "libc++.1.dylib"
-      # we need to build inside this directory as well, so we have to make it writeable
-      chmod +w ../UniversalDetector -R
     '' else ''
       for f in Makefile.linux ../UniversalDetector/Makefile.linux ; do
         substituteInPlace $f \
@@ -52,15 +50,16 @@ stdenv.mkDerivation rec {
     lib.optionals stdenv.isLinux [ gnustep.make ] ++
     lib.optionals stdenv.isDarwin [ xcbuildHook ];
 
-  NIX_CFLAGS_COMPILE = [ "-fno-objc-arc" ];
+  xcbuildFlags = [
+    "-target unar"
+    "-target lsar"
+    "-configuration Release"
+    "MACOSX_DEPLOYMENT_TARGET=10.12"
+    "CLANG_LINK_OBJC_RUNTIME=NO"
+  ];
 
   buildPhase =
-    if stdenv.isDarwin then ''
-      for target in XADMaster unrar lsar; do
-        xcodebuild -target "$target" -project "./XADMaster.xcodeproj" \
-          -configuration Release SYMROOT=build MACOSX_DEPLOYMENT_TARGET=10.12
-      done
-    '' else ''
+    lib.optionalString (!stdenv.isDarwin) ''
       make -f Makefile.linux
     '';
 
@@ -73,7 +72,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm555 -t $out/bin lsar unar
+    install -Dm555 -t $out/bin ${lib.optionalString stdenv.isDarwin "Products/Release"}/{lsar,unar}
     for f in lsar unar; do
       installManPage ./Extra/$f.?
       installShellCompletion --bash --name $f ./Extra/$f.bash_completion
```
