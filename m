From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.bonsai: init at 2.2.0
Date: Mon, 28 Nov 2022 17:42:23 +0000
Message-ID: <203479.patch.8599b74810cc@nixpkgs.nixlore.dev>
In-Reply-To: <203479@nixpkgs.nixlore.dev>
References: <203479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203479/commits/8599b74810cc95f0a1275de64f3e6aa64386ae12
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/maui/bonsai.nix  | 42 ++++++++++++++++++++++++++++++
 pkgs/applications/maui/default.nix |  1 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/maui/bonsai.nix

diff --git a/pkgs/applications/maui/bonsai.nix b/pkgs/applications/maui/bonsai.nix
new file mode 100644
index 000000000000..dcfade37f410
--- /dev/null
+++ b/pkgs/applications/maui/bonsai.nix
@@ -0,0 +1,42 @@
+{ lib
+, mkDerivation
+, cmake
+, extra-cmake-modules
+, kcoreaddons
+, ki18n
+, kirigami2
+, mauikit
+, mauikit-filebrowsing
+, qtquickcontrols2
+, libgit2
+, mauikit-texteditor
+, sonnet
+}:
+
+mkDerivation {
+  pname = "bonsai";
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
+    libgit2
+    mauikit
+    mauikit-filebrowsing
+    mauikit-texteditor
+    qtquickcontrols2
+    sonnet
+  ];
+
+  meta = with lib; {
+    description = "Mobile Git repository manager";
+    homepage = "https://invent.kde.org/maui/bonsai";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/applications/maui/default.nix b/pkgs/applications/maui/default.nix
index edb6837deaa3..0a15ecec6e19 100644
--- a/pkgs/applications/maui/default.nix
+++ b/pkgs/applications/maui/default.nix
@@ -70,6 +70,7 @@ let
       mauiman = callPackage ./mauiman.nix { };
 
       # applications
+      bonsai = callPackage ./bonsai.nix { };
       booth = callPackage ./booth.nix { };
       buho = callPackage ./buho.nix { };
       clip = callPackage ./clip.nix { };
