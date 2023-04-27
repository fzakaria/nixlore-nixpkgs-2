From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_super-slicer-latest_2.4.58.3_=E2=86=92_2.5.?= =?utf-8?q?59.2?=
Date: Thu, 27 Apr 2023 17:05:45 +0000
Message-ID: <222788.c1526044678@nixpkgs.nixlore.dev>
In-Reply-To: <222788@nixpkgs.nixlore.dev>
References: <222788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222788#issuecomment-1526044678
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch works for me, but I'm not confident it is the best solution.

```
diff --git c/pkgs/applications/misc/prusa-slicer/super-slicer.nix i/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index 147f3484f18..398962c46f9 100644
--- c/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ i/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -11,8 +11,8 @@ let
       patches = null;
     };
     latest = {
-      version = "2.4.58.3";
-      sha256 = "sha256-pEZcBEvK4Mq8nytiXLJvta7Bk6qZRJfTNrYz7N/aUAE=";
+      version = "2.5.59.2";
+      sha256 = "sha256-IgE+NWy2DUrPR2ROfK1F67e8B3eoM9yRVQ0GZTxJ42I=";
       patches = [
         # Fix detection of TBB, see https://github.com/prusa3d/PrusaSlicer/issues/6355
         (fetchpatch {
diff --git c/pkgs/top-level/all-packages.nix i/pkgs/top-level/all-packages.nix
index 17cc6784d66..64a9107eed2 100644
--- c/pkgs/top-level/all-packages.nix
+++ i/pkgs/top-level/all-packages.nix
@@ -33840,7 +33840,9 @@ with pkgs;
 
   super-slicer = darwin.apple_sdk_11_0.callPackage ../applications/misc/prusa-slicer/super-slicer.nix { };
 
-  super-slicer-latest = super-slicer.latest;
+  super-slicer-latest = (darwin.apple_sdk_11_0.callPackage ../applications/misc/prusa-slicer/super-slicer.nix {
+    prusa-slicer = prusa-slicer.override { tbb = tbb_2021_8; };
+  }).latest;
 
   snapmaker-luban = callPackage ../applications/misc/snapmaker-luban { };
 ```
