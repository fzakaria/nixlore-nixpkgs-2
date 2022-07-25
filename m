From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.umbrello: init at 22.04.3
Date: Mon, 25 Jul 2022 08:43:21 +0000
Message-ID: <182794.patch.4d2359d5d6b8@nixpkgs.nixlore.dev>
In-Reply-To: <182794@nixpkgs.nixlore.dev>
References: <182794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182794/commits/4d2359d5d6b830d374457f55a9833a119ef6eec8
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix  |  1 +
 pkgs/applications/kde/umbrello.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/kde/umbrello.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 316798712075..29bfaecd0a63 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -230,6 +230,7 @@ let
       skanlite = callPackage ./skanlite.nix {};
       skanpage = callPackage ./skanpage.nix {};
       spectacle = callPackage ./spectacle.nix {};
+      umbrello = callPackage ./umbrello.nix {};
       yakuake = callPackage ./yakuake.nix {};
       zanshin = callPackage ./zanshin.nix {};
     };
diff --git a/pkgs/applications/kde/umbrello.nix b/pkgs/applications/kde/umbrello.nix
new file mode 100644
index 000000000000..4746e1976bf1
--- /dev/null
+++ b/pkgs/applications/kde/umbrello.nix
@@ -0,0 +1,25 @@
+{ mkDerivation
+, lib
+, extra-cmake-modules
+, cmake
+, karchive
+, ki18n
+, kiconthemes
+, kdelibs4support
+, ktexteditor
+}:
+
+mkDerivation {
+  pname = "umbrello";
+  meta = {
+    homepage = "https://umbrello.kde.org/";
+    description = "A Unified Modelling Language (UML) diagram program";
+    license = [ lib.licenses.gpl2 ];
+  };
+  nativeBuildInputs = [
+    cmake extra-cmake-modules
+  ];
+  propagatedBuildInputs = [
+    karchive ki18n kiconthemes kdelibs4support ktexteditor
+  ];
+}
