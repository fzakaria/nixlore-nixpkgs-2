From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: fix cross
Date: Sun, 06 Aug 2023 04:19:21 +0000
Message-ID: <247446.patch.51124431809d@nixpkgs.nixlore.dev>
In-Reply-To: <247446@nixpkgs.nixlore.dev>
References: <247446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247446/commits/51124431809dc829a52c23a67f70ca8ba4dc710e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes cross compilation of klayout by adding the `.dev`
outputs of its QT dependencies to its `nativeBuildInputs`.
---
 pkgs/applications/misc/klayout/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
index 9a535dfa8b52..7810b11e9789 100644
--- a/pkgs/applications/misc/klayout/default.nix
+++ b/pkgs/applications/misc/klayout/default.nix
@@ -1,6 +1,8 @@
 { lib, mkDerivation, fetchFromGitHub
 , python3, ruby, qtbase, qtmultimedia, qttools, qtxmlpatterns
+, qmake
 , which, perl
+, buildPackages
 }:
 
 mkDerivation rec {
@@ -24,12 +26,16 @@ mkDerivation rec {
     perl
     python3
     ruby
+    qtbase.dev
+    qtmultimedia.dev
+    qtxmlpatterns.dev
+    qttools.dev
   ];
 
   buildInputs = [
     qtbase
-    qtmultimedia
     qttools
+    qtmultimedia
     qtxmlpatterns
   ];
 
