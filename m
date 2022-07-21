From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.kirigami-gallery: init at 22.04.3
Date: Thu, 21 Jul 2022 13:27:26 +0000
Message-ID: <182339.patch.2fb28bdafcd5@nixpkgs.nixlore.dev>
In-Reply-To: <182339@nixpkgs.nixlore.dev>
References: <182339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182339/commits/2fb28bdafcd5a60d61bbbece3721b17293611940
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix          |  1 +
 pkgs/applications/kde/kirigami-gallery.nix | 31 ++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/kde/kirigami-gallery.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 146ee9b145a7..316798712075 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -145,6 +145,7 @@ let
       kio-extras = callPackage ./kio-extras.nix {};
       kio-gdrive = callPackage ./kio-gdrive.nix {};
       kipi-plugins = callPackage ./kipi-plugins.nix {};
+      kirigami-gallery = callPackage ./kirigami-gallery.nix {};
       kitinerary = callPackage ./kitinerary.nix {};
       kldap = callPackage ./kldap.nix {};
       kleopatra = callPackage ./kleopatra.nix {};
diff --git a/pkgs/applications/kde/kirigami-gallery.nix b/pkgs/applications/kde/kirigami-gallery.nix
new file mode 100644
index 000000000000..5365a00919aa
--- /dev/null
+++ b/pkgs/applications/kde/kirigami-gallery.nix
@@ -0,0 +1,31 @@
+{ mkDerivation
+, lib
+, kirigami2
+, extra-cmake-modules
+, kitemmodels
+, qtgraphicaleffects
+, qtquickcontrols2
+, qttools
+, qtbase
+}:
+
+mkDerivation rec {
+  pname = "kirigami-gallery";
+
+  nativeBuildInputs = [ extra-cmake-modules qttools ];
+
+  buildInputs = [
+    qtgraphicaleffects
+    qtquickcontrols2
+    kirigami2
+    kitemmodels
+  ];
+
+  meta = with lib; {
+    homepage = "https://apps.kde.org/kirigami2.gallery/";
+    description = "View examples of Kirigami components";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ shadowrz ];
+    broken = lib.versionOlder qtbase.version "5.15";
+  };
+}
