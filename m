From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kde: link frameworkintegration to kpackage
Date: Sat, 03 Apr 2021 21:38:33 +0000
Message-ID: <118438.patch.a311f805007b@nixpkgs.nixlore.dev>
In-Reply-To: <118438@nixpkgs.nixlore.dev>
References: <118438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118438/commits/a311f805007bf5f8f54427209668b5ced3bc1cad
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/frameworkintegration.nix       | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
index 58b064806e52..d9c69f44dd02 100644
--- a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
+++ b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
@@ -2,7 +2,8 @@
   mkDerivation, lib,
   extra-cmake-modules,
   kbookmarks, kcompletion, kconfig, kconfigwidgets, ki18n, kiconthemes, kio,
-  knewstuff, knotifications, kpackage, kwidgetsaddons, libXcursor, qtx11extras
+  knewstuff, knotifications, kpackage, kwidgetsaddons, libXcursor, qtx11extras,
+  kpackage
 }:
 
 mkDerivation {
@@ -14,4 +15,7 @@ mkDerivation {
     kwidgetsaddons libXcursor qtx11extras
   ];
   propagatedBuildInputs = [ kconfigwidgets kiconthemes ];
+  postInstall=''
+    ln -s {${kpackage},$out}/libexec
+  '';
 }
