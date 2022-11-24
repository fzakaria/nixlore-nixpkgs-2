From: "Niko Strijbol" <strijbol.niko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lokalize: init at 22.12.3
Date: Thu, 24 Nov 2022 21:38:22 +0000
Message-ID: <202740.patch.fb9dfe8db951@nixpkgs.nixlore.dev>
In-Reply-To: <202740@nixpkgs.nixlore.dev>
References: <202740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202740/commits/fb9dfe8db951123eb4f237d10423b08900ab8a3d
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously attempted at #89743.
Also works towards #62168.
---
 pkgs/applications/kde/default.nix  |  1 +
 pkgs/applications/kde/lokalize.nix | 35 ++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/kde/lokalize.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 6968c50c6099..a949cd31bf8f 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -217,6 +217,7 @@ let
       libksane = callPackage ./libksane.nix {};
       libksieve = callPackage ./libksieve.nix {};
       libktorrent = callPackage ./libktorrent.nix {};
+      lokalize = callPackage ./lokalize.nix {};
       mailcommon = callPackage ./mailcommon.nix {};
       mailimporter = callPackage ./mailimporter.nix {};
       marble = callPackage ./marble.nix {};
diff --git a/pkgs/applications/kde/lokalize.nix b/pkgs/applications/kde/lokalize.nix
new file mode 100644
index 000000000000..58e884e4caa8
--- /dev/null
+++ b/pkgs/applications/kde/lokalize.nix
@@ -0,0 +1,35 @@
+{ mkDerivation
+, lib
+, extra-cmake-modules
+, qtbase
+, kactivities
+, kross
+, qtscript
+, hunspell
+, gettext
+}:
+
+mkDerivation rec {
+  pname = "lokalize";
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ extra-cmake-modules ];
+
+  propagatedBuildInputs = [
+    kross
+    qtscript
+    hunspell
+    kactivities
+    qtbase
+    gettext
+  ];
+
+  meta = with lib; {
+    homepage = "https://apps.kde.org/lokalize/";
+    description = "Computer-aided translation system that focuses on productivity and quality assurance";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ niknetniko ];
+    broken = lib.versionOlder qtbase.version "5.15";
+  };
+}
