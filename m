From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kgoldrunner: init at 21.08.0
Date: Wed, 22 Sep 2021 09:59:55 +0000
Message-ID: <138923.patch.2256a46d360f@nixpkgs.nixlore.dev>
In-Reply-To: <138923@nixpkgs.nixlore.dev>
References: <138923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138923/commits/2256a46d360f8a33a548e3a7c3a254a5e9d60c14
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix     |  1 +
 pkgs/applications/kde/kgoldrunner.nix | 15 +++++++++++++++
 pkgs/top-level/aliases.nix            |  2 +-
 3 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/kde/kgoldrunner.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 686007588410..e4cdeb309d11 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -129,6 +129,7 @@ let
       kfloppy = callPackage ./kfloppy.nix {};
       kgeography = callPackage ./kgeography.nix {};
       kget = callPackage ./kget.nix {};
+      kgoldrunner = callPackage ./kgoldrunner.nix {};
       kgpg = callPackage ./kgpg.nix {};
       khelpcenter = callPackage ./khelpcenter.nix {};
       kidentitymanagement = callPackage ./kidentitymanagement.nix {};
diff --git a/pkgs/applications/kde/kgoldrunner.nix b/pkgs/applications/kde/kgoldrunner.nix
new file mode 100644
index 000000000000..5e9aaf54bc61
--- /dev/null
+++ b/pkgs/applications/kde/kgoldrunner.nix
@@ -0,0 +1,15 @@
+{ lib, mkDerivation, extra-cmake-modules, kio, kxmlgui, libkdegames }:
+
+mkDerivation {
+  pname = "kgoldrunner";
+
+  nativeBuildInputs = [ extra-cmake-modules ];
+  buildInputs = [ kio kxmlgui libkdegames ];
+
+  meta = with lib; {
+    homepage = "https://apps.kde.org/kgoldrunner/";
+    description = "Hunt gold, dodge enemies and solve puzzles";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dde0c63b9aad..9c297d45e491 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1166,7 +1166,7 @@ mapAliases ({
     kdenlive kdf kdialog kdiamond
     keditbookmarks
     kfind kfloppy
-    kget kgpg
+    kget kgoldrunner kgpg
     khelpcenter
     kig kigo killbots kitinerary
     kleopatra klettres klines
