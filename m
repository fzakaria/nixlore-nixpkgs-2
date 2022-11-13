From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/78] flutter.mkFlutterApp: Don't use autoPatchelf on package cache
Date: Sun, 13 Nov 2022 13:25:56 +0000
Message-ID: <201027.patch.8f9aa6b18bef@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/8f9aa6b18befaa6bd6f5cb1a328a9528bc4bd761
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this may be beneficial for packages that ship native binaries, this causes issues due to Flutter packages that have inappropriately uploaded build artifacts (such as those from example subprojects) to pub.dev.
---
 pkgs/build-support/flutter/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 6d756ea188a0..379953b6dfc9 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenvNoCC
-, autoPatchelfHook
 , nukeReferences
 , llvmPackages_13
 , cacert
@@ -111,12 +110,10 @@ let
 
   });
 
-  nativeBuildInputs = [ flutter autoPatchelfHook ] ++ lib.optionals (args ? nativeBuildInputs) args.nativeBuildInputs;
+  nativeBuildInputs = [ flutter ] ++ lib.optionals (args ? nativeBuildInputs) args.nativeBuildInputs;
 
   buildInputs = lib.optionals (args ? buildInputs) args.buildInputs;
 
-  dontAutoPatchelf = true;
-
   configurePhase = ''
     runHook preConfigure
 
@@ -152,8 +149,6 @@ let
     # prepare
     export HOME="$depsFolder"
 
-    # binaries need to be patched
-    autoPatchelf -- "$depsFolder"
 
     runHook postConfigure
   '';
@@ -187,9 +182,6 @@ let
       ln -s $f $out/bin/$(basename $f)
     done
 
-    # this confuses autopatchelf hook otherwise
-    rm -rf "$depsFolder"
-
     # make *.so executable
     find $out/app -iname "*.so" -type f -exec chmod +x {} +
 
