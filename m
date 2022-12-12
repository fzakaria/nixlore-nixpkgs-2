From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.strike: init at 2.2.0
Date: Mon, 12 Dec 2022 16:05:22 +0000
Message-ID: <205794.patch.6d781e8b7850@nixpkgs.nixlore.dev>
In-Reply-To: <205794@nixpkgs.nixlore.dev>
References: <205794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205794/commits/6d781e8b78507a6d60278ed5306899133f2b3dae
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/maui/default.nix |  1 +
 pkgs/applications/maui/strike.nix  | 40 ++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/maui/strike.nix

diff --git a/pkgs/applications/maui/default.nix b/pkgs/applications/maui/default.nix
index edb6837deaa3..ac2a66a245ed 100644
--- a/pkgs/applications/maui/default.nix
+++ b/pkgs/applications/maui/default.nix
@@ -78,6 +78,7 @@ let
       nota = callPackage ./nota.nix { };
       pix = callPackage ./pix.nix { };
       shelf = callPackage ./shelf.nix { };
+      strike = callPackage ./strike.nix { };
       vvave = callPackage ./vvave.nix { };
     };
 
diff --git a/pkgs/applications/maui/strike.nix b/pkgs/applications/maui/strike.nix
new file mode 100644
index 000000000000..c1d793562c17
--- /dev/null
+++ b/pkgs/applications/maui/strike.nix
@@ -0,0 +1,40 @@
+{ lib
+, mkDerivation
+, cmake
+, extra-cmake-modules
+, kcoreaddons
+, ki18n
+, kirigami2
+, mauikit
+, mauikit-filebrowsing
+, mauikit-texteditor
+, sonnet
+, qmltermwidget
+}:
+
+mkDerivation {
+  pname = "strike";
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kcoreaddons
+    ki18n
+    kirigami2
+    mauikit
+    mauikit-filebrowsing
+    mauikit-texteditor
+    qmltermwidget
+    sonnet
+  ];
+
+  meta = with lib; {
+    description = "Convergent terminal emulator";
+    homepage = "https://invent.kde.org/maui/station";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
