From: "Gaelan Steele" <gbs@canishe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calamares: fix python and enable parallel builds
Date: Sun, 07 Mar 2021 17:29:22 +0000
Message-ID: <115344.patch.c7ae85248f12@nixpkgs.nixlore.dev>
In-Reply-To: <115344@nixpkgs.nixlore.dev>
References: <115344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115344/commits/c7ae85248f124ebbc3556c426fe87f59f411c6b3
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point boost started requiring enablePython to build with python
support, which calamares wants. While we're at, turn on parallel builds;
they were disabled at some point with no justification, and it seems to
build and run fine without.
---
 pkgs/tools/misc/calamares/default.nix | 2 --
 pkgs/top-level/all-packages.nix       | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
index e79774da9177..fd3f9d9ebaa4 100644
--- a/pkgs/tools/misc/calamares/default.nix
+++ b/pkgs/tools/misc/calamares/default.nix
@@ -21,8 +21,6 @@ mkDerivation rec {
     qtquickcontrols qtsvg qttools qtwebengine.dev util-linux
   ];
 
-  enableParallelBuilding = false;
-
   cmakeFlags = [
     "-DPYTHON_LIBRARY=${python}/lib/lib${python.libPrefix}.so"
     "-DPYTHON_INCLUDE_DIR=${python}/include/${python.libPrefix}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8403e1a925b2..3ac39fa030aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1838,7 +1838,7 @@ in
 
   calamares = libsForQt514.callPackage ../tools/misc/calamares {
     python = python3;
-    boost = pkgs.boost.override { python = python3; };
+    boost = pkgs.boost.override { enablePython = true; python = python3; };
   };
 
   candle = libsForQt5.callPackage ../applications/misc/candle { };
