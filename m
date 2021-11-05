From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] Revert "meson: add myself as maintainer"
Date: Fri, 05 Nov 2021 18:49:57 +0000
Message-ID: <144779.patch.e36258f70178@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779/commits/e36258f70178a564553e22d084964085b3e3a499
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5dc14c358c96fb2eb54fbea4f10e8ba7d1032fd4.
---
 .../tools/build-managers/meson/0.60/default.nix   | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/0.60/default.nix b/pkgs/development/tools/build-managers/meson/0.60/default.nix
index b9e075fdb580..7d06f770eb85 100644
--- a/pkgs/development/tools/build-managers/meson/0.60/default.nix
+++ b/pkgs/development/tools/build-managers/meson/0.60/default.nix
@@ -85,18 +85,9 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     homepage = "https://mesonbuild.com";
-    description = "An open source, fast and friendly build system made in Python";
-    longDescription = ''
-      Meson is an open source build system meant to be both extremely fast, and,
-      even more importantly, as user friendly as possible.
-
-      The main design point of Meson is that every moment a developer spends
-      writing or debugging build definitions is a second wasted. So is every
-      second spent waiting for the build system to actually start compiling
-      code.
-    '';
+    description = "SCons-like build system that use python as a front-end language and Ninja as a building backend";
     license = licenses.asl20;
-    maintainers = with maintainers; [ jtojnar mbe AndersonTorres ];
-    inherit (python3.meta) platforms;
+    maintainers = with maintainers; [ jtojnar mbe ];
+    platforms = platforms.all;
   };
 }
