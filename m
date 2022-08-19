From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ksanecore: init 22.08.0
Date: Fri, 19 Aug 2022 13:58:24 +0000
Message-ID: <187453.patch.48d64e9c891d@nixpkgs.nixlore.dev>
In-Reply-To: <187453@nixpkgs.nixlore.dev>
References: <187453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187453/commits/48d64e9c891dcb5cf74ee6a668c790b8f458982a
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new dependency of libksane
---
 maintainers/maintainer-list.nix     |  6 ++++++
 pkgs/applications/kde/default.nix   |  1 +
 pkgs/applications/kde/ksanecore.nix | 15 +++++++++++++++
 pkgs/applications/kde/libksane.nix  |  5 +++--
 4 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/kde/ksanecore.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f012c1b4495d..05b5cb8d30d6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -810,6 +810,12 @@
     githubId = 7112447;
     name = "Andre S. Ramos";
   };
+  andrevmatos = {
+    email = "andrevmatos@gmail.com";
+    github = "andrevmatos";
+    githubId = 587021;
+    name = "André V L Matos";
+  };
   andrew-d = {
     email = "andrew@du.nham.ca";
     github = "andrew-d";
diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 29bfaecd0a63..8414db45d59a 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -186,6 +186,7 @@ let
       kreversi = callPackage ./kreversi.nix {};
       krfb = callPackage ./krfb.nix {};
       kruler = callPackage ./kruler.nix {};
+      ksanecore = callPackage ./ksanecore.nix {};
       kshisen = callPackage ./kshisen.nix {};
       ksmtp = callPackage ./ksmtp {};
       kspaceduel = callPackage ./kspaceduel.nix {};
diff --git a/pkgs/applications/kde/ksanecore.nix b/pkgs/applications/kde/ksanecore.nix
new file mode 100644
index 000000000000..4ba18ffca1df
--- /dev/null
+++ b/pkgs/applications/kde/ksanecore.nix
@@ -0,0 +1,15 @@
+{
+  mkDerivation, lib,
+  extra-cmake-modules, qtbase,
+  ki18n, sane-backends
+}:
+
+mkDerivation {
+  pname = "ksanecore";
+  nativeBuildInputs = [ extra-cmake-modules ];
+  buildInputs = [ qtbase ki18n sane-backends ];
+  meta = with lib; {
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ andrevmatos ];
+  };
+}
diff --git a/pkgs/applications/kde/libksane.nix b/pkgs/applications/kde/libksane.nix
index 79274d4396f4..8dee898412b8 100644
--- a/pkgs/applications/kde/libksane.nix
+++ b/pkgs/applications/kde/libksane.nix
@@ -2,7 +2,7 @@
   mkDerivation, lib,
   extra-cmake-modules, qtbase,
   ki18n, ktextwidgets, kwallet, kwidgetsaddons,
-  sane-backends
+  ksanecore, sane-backends
 }:
 
 mkDerivation {
@@ -12,5 +12,6 @@ mkDerivation {
     maintainers = with maintainers; [ polendri ];
   };
   nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [ qtbase ki18n ktextwidgets kwallet kwidgetsaddons sane-backends ];
+  buildInputs = [ qtbase ki18n ktextwidgets kwallet kwidgetsaddons ];
+  propagatedBuildInputs = [ ksanecore sane-backends ];
 }
