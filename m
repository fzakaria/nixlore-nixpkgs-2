From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krusader: move to file-managers
Date: Tue, 28 Jun 2022 03:20:25 +0000
Message-ID: <179400.patch.e3b17ac5c337@nixpkgs.nixlore.dev>
In-Reply-To: <179400@nixpkgs.nixlore.dev>
References: <179400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179400/commits/e3b17ac5c33726c79d98de308e48a11742471201
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/krusader/default.nix        | 47 +++++++++++++++++++
 pkgs/applications/misc/krusader/default.nix   | 26 ----------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 49 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/applications/file-managers/krusader/default.nix
 delete mode 100644 pkgs/applications/misc/krusader/default.nix

diff --git a/pkgs/applications/file-managers/krusader/default.nix b/pkgs/applications/file-managers/krusader/default.nix
new file mode 100644
index 000000000000..9895cc108ef6
--- /dev/null
+++ b/pkgs/applications/file-managers/krusader/default.nix
@@ -0,0 +1,47 @@
+{ mkDerivation
+, lib
+, fetchurl
+, extra-cmake-modules
+, kdoctools
+, wrapGAppsHook
+, karchive
+, kconfig
+, kcrash
+, kguiaddons
+, kinit
+, kparts
+, kwindowsystem
+}:
+
+mkDerivation rec {
+  pname = "krusader";
+  version = "2.7.2";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/${pname}/${version}/${pname}-${version}.tar.xz";
+    hash = "sha256-QaOaQ7PELdHR7K6obfMMr/agYf7MHWb2CFmyo8qXYQk=";
+  };
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    wrapGAppsHook
+  ];
+
+  propagatedBuildInputs = [
+    karchive
+    kconfig
+    kcrash
+    kguiaddons
+    kinit
+    kparts
+    kwindowsystem
+  ];
+
+  meta = with lib; {
+    homepage = "http://www.krusader.org";
+    description = "Norton/Total Commander clone for KDE";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ sander turion ];
+  };
+}
diff --git a/pkgs/applications/misc/krusader/default.nix b/pkgs/applications/misc/krusader/default.nix
deleted file mode 100644
index 585dfe3e04f1..000000000000
--- a/pkgs/applications/misc/krusader/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  mkDerivation, fetchurl, lib,
-  extra-cmake-modules, kdoctools, wrapGAppsHook,
-  karchive, kconfig, kcrash, kguiaddons, kinit, kparts, kwindowsystem
-}:
-
-mkDerivation rec {
-  pname = "krusader";
-  version = "2.7.2";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/${pname}-${version}.tar.xz";
-    sha256 = "02b1jz5a7cjr13v6c7fczrhs1xmg1krnva5fxk8x2bf4nd1rm8s1";
-  };
-
-  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
-
-  propagatedBuildInputs = [ karchive kconfig kcrash kguiaddons kinit kparts kwindowsystem ];
-
-  meta = with lib; {
-    description = "Norton/Total Commander clone for KDE";
-    homepage = "http://www.krusader.org";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ sander turion ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77a9dbcb6ac5..2b74ecfea2f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1582,6 +1582,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration Foundation;
   };
 
+  krusader = libsForQt5.callPackage ../applications/file-managers/krusader { };
+
   lf = callPackage ../applications/file-managers/lf { };
 
   llama = callPackage ../applications/file-managers/llama { };
@@ -27928,8 +27930,6 @@ with pkgs;
 
   krita = libsForQt5.callPackage ../applications/graphics/krita { };
 
-  krusader = libsForQt5.callPackage ../applications/misc/krusader { };
-
   ksuperkey = callPackage ../tools/X11/ksuperkey { };
 
   ktimetracker = libsForQt5.callPackage ../applications/office/ktimetracker { };
