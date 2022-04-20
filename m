From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] kate: 21.08.3 -> 21.12.2
Date: Wed, 20 Apr 2022 08:05:43 +0000
Message-ID: <169410.patch.bcf0de51c8ea@nixpkgs.nixlore.dev>
In-Reply-To: <169410@nixpkgs.nixlore.dev>
References: <169410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169410/commits/bcf0de51c8ead0ecc5d66adb6216072f94be6adb
X-GitHub-Login: elken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This out-of-band update is necessary to fix CVE-2022-23853.
---
 pkgs/applications/kde/default.nix | 3 ++-
 pkgs/applications/kde/kate.nix    | 9 ++++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 9bfe71e196e0..667a9cc3d800 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -39,7 +39,8 @@ let
   mkDerivation = args:
     let
       inherit (args) pname;
-      inherit (srcs.${pname}) src version;
+      src = args.src or srcs.${pname}.src;
+      version = args.version or srcs.${pname}.version;
       mkDerivation =
         libsForQt5.callPackage ({ mkDerivation }: mkDerivation) {};
     in
diff --git a/pkgs/applications/kde/kate.nix b/pkgs/applications/kde/kate.nix
index 713d7dbe830c..08abaf7a700d 100644
--- a/pkgs/applications/kde/kate.nix
+++ b/pkgs/applications/kde/kate.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation, lib,
+  mkDerivation, lib, fetchurl,
   extra-cmake-modules, kdoctools,
   kactivities, kconfig, kcrash, kdbusaddons, kguiaddons, kiconthemes, ki18n,
   kinit, kio, kitemmodels, kjobwidgets, knewstuff, knotifications, konsole,
@@ -16,6 +16,13 @@ mkDerivation {
     maintainers = [ lib.maintainers.ttuegel ];
   };
 
+  version = "21.12.2";
+  src = fetchurl {
+    url = "mirror://kde/stable/release-service/21.12.2/src/kate-21.12.2.tar.xz";
+    sha256 = "0r59rfyrbs50w9brl4rrq1wdfmrr3sz7plw2pqlc5xpzngrdlhs1";
+    name = "kate-21.12.2.tar.xz";
+  };
+
   # InitialPreference values are too high and end up making kate &
   # kwrite defaults for anything considered text/plain. Resetting to
   # 1, which is the default.
