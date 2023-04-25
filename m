From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kbibtex: 0.9.3.2 -> 0.10.0
Date: Tue, 25 Apr 2023 23:38:44 +0000
Message-ID: <228229.patch.7dccfdf38e9c@nixpkgs.nixlore.dev>
In-Reply-To: <228229@nixpkgs.nixlore.dev>
References: <228229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228229/commits/7dccfdf38e9cb76fb845b5372f18eb8da011de82
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://invent.kde.org/office/kbibtex/-/raw/v0.10.0/ChangeLog
---
 pkgs/applications/office/kbibtex/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/kbibtex/default.nix b/pkgs/applications/office/kbibtex/default.nix
index 8e799917304e..1b80627b222e 100644
--- a/pkgs/applications/office/kbibtex/default.nix
+++ b/pkgs/applications/office/kbibtex/default.nix
@@ -8,6 +8,7 @@
 , qtxmlpatterns
 , qtwebengine
 , qca-qt5
+, qtnetworkauth
 # KDE
 , ki18n
 , kxmlgui
@@ -28,13 +29,13 @@
 
 mkDerivation rec {
   pname = "kbibtex";
-  version = "0.9.3.2";
+  version = "0.10.0";
 
   src = let
     majorMinorPatch = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
   in fetchurl {
     url = "mirror://kde/stable/KBibTeX/${majorMinorPatch}/kbibtex-${version}.tar.xz";
-    hash = "sha256-BzPCTKMiMnzz2S+jbk4ZbEudyJX5EaTDVY59te/AxFc=";
+    hash = "sha256-sSeyQKfNd8U4YZ3IgqOZs8bM13oEQopJevkG8U0JuMQ=";
   };
 
   nativeBuildInputs = [
@@ -46,6 +47,7 @@ mkDerivation rec {
     qtxmlpatterns
     qtwebengine
     qca-qt5
+    qtnetworkauth
     # TODO qtoauth
     ki18n
     kxmlgui
