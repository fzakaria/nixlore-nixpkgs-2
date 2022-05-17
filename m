From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsForQt5.mauiPackages.pix: init at 2.1.2
Date: Tue, 17 May 2022 02:08:19 +0000
Message-ID: <173337.patch.68aa92f5b64d@nixpkgs.nixlore.dev>
In-Reply-To: <173337@nixpkgs.nixlore.dev>
References: <173337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173337/commits/68aa92f5b64d3d7e0410e38224fd3c3124355377
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/maui/default.nix |  1 +
 pkgs/applications/maui/pix.nix     | 52 ++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/maui/pix.nix

diff --git a/pkgs/applications/maui/default.nix b/pkgs/applications/maui/default.nix
index e0684f68fec7..97cc9a92e6de 100644
--- a/pkgs/applications/maui/default.nix
+++ b/pkgs/applications/maui/default.nix
@@ -74,6 +74,7 @@ let
       communicator = callPackage ./communicator.nix { };
       index = callPackage ./index.nix { };
       nota = callPackage ./nota.nix { };
+      pix = callPackage ./pix.nix { };
       shelf = callPackage ./shelf.nix { };
       vvave = callPackage ./vvave.nix { };
     };
diff --git a/pkgs/applications/maui/pix.nix b/pkgs/applications/maui/pix.nix
new file mode 100644
index 000000000000..6794da74c3a7
--- /dev/null
+++ b/pkgs/applications/maui/pix.nix
@@ -0,0 +1,52 @@
+{ lib
+, mkDerivation
+, cmake
+, extra-cmake-modules
+, applet-window-buttons
+, karchive
+, kcoreaddons
+, ki18n
+, kio
+, kirigami2
+, mauikit
+, mauikit-filebrowsing
+, mauikit-imagetools
+, qtmultimedia
+, qtquickcontrols2
+, qtlocation
+, exiv2
+, kquickimageedit
+}:
+
+mkDerivation {
+  pname = "pix";
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    applet-window-buttons
+    karchive
+    kcoreaddons
+    ki18n
+    kio
+    kirigami2
+    mauikit
+    mauikit-filebrowsing
+    mauikit-imagetools
+    qtmultimedia
+    qtquickcontrols2
+    qtlocation
+    exiv2
+    kquickimageedit
+  ];
+
+  meta = with lib; {
+    description = "Image gallery application";
+    homepage = "https://invent.kde.org/maui/pix";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
