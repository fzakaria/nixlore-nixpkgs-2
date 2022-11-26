From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] filelight: add missing dependencies
Date: Sat, 26 Nov 2022 06:56:44 +0000
Message-ID: <202990.patch.21e91b4261dd@nixpkgs.nixlore.dev>
In-Reply-To: <202990@nixpkgs.nixlore.dev>
References: <202990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202990/commits/21e91b4261dddb511e37b2ab07b08ceb53fe74a9
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

filelight no longer segfaults on startup. Added required dependencies on
kirigami2 and kquickcharts.

See https://invent.kde.org/utilities/filelight/-/commit/296d077b4b2f1e6827c5f8c3cdd3467b311520cc
---
 pkgs/applications/kde/filelight.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/filelight.nix b/pkgs/applications/kde/filelight.nix
index f861c04a7287..239432a54d38 100644
--- a/pkgs/applications/kde/filelight.nix
+++ b/pkgs/applications/kde/filelight.nix
@@ -1,7 +1,7 @@
 {
   mkDerivation, lib,
   extra-cmake-modules, kdoctools,
-  kio, kparts, kxmlgui, qtbase, qtscript, solid, qtquickcontrols2, kdeclarative
+  kio, kparts, kxmlgui, qtbase, qtscript, solid, qtquickcontrols2, kdeclarative, kirigami2, kquickcharts
 }:
 
 mkDerivation {
@@ -15,7 +15,7 @@ mkDerivation {
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   propagatedBuildInputs = [
-    kio kparts kxmlgui qtscript solid qtquickcontrols2 kdeclarative
+    kio kparts kxmlgui qtscript solid qtquickcontrols2 kdeclarative kirigami2 kquickcharts
   ];
   outputs = [ "out" "dev" ];
 }
