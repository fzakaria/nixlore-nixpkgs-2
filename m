From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.fiery: init at 1.0.1
Date: Mon, 12 Dec 2022 15:43:12 +0000
Message-ID: <205792.patch.6864f04ba0b5@nixpkgs.nixlore.dev>
In-Reply-To: <205792@nixpkgs.nixlore.dev>
References: <205792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205792/commits/6864f04ba0b56f4df41079a1dc865c5b08be2229
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/maui/default.nix |  1 +
 pkgs/applications/maui/fiery.nix   | 48 ++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/maui/fiery.nix

diff --git a/pkgs/applications/maui/default.nix b/pkgs/applications/maui/default.nix
index edb6837deaa3..dba7a715ec18 100644
--- a/pkgs/applications/maui/default.nix
+++ b/pkgs/applications/maui/default.nix
@@ -74,6 +74,7 @@ let
       buho = callPackage ./buho.nix { };
       clip = callPackage ./clip.nix { };
       communicator = callPackage ./communicator.nix { };
+      fiery = callPackage ./fiery.nix { };
       index = callPackage ./index.nix { };
       nota = callPackage ./nota.nix { };
       pix = callPackage ./pix.nix { };
diff --git a/pkgs/applications/maui/fiery.nix b/pkgs/applications/maui/fiery.nix
new file mode 100644
index 000000000000..481779a6cab7
--- /dev/null
+++ b/pkgs/applications/maui/fiery.nix
@@ -0,0 +1,48 @@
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
+, mauikit-accounts
+, mauikit-texteditor
+, qtmultimedia
+, qtquickcontrols2
+}:
+
+mkDerivation {
+  pname = "buho";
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
+    mauikit-accounts
+    mauikit-texteditor
+    qtmultimedia
+    qtquickcontrols2
+  ];
+
+  meta = with lib; {
+    description = "Task and Note Keeper";
+    homepage = "https://invent.kde.org/maui/buho";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
