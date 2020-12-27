From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kquickimageedit: 0.1 -> 0.1.2 and fix up casing
Date: Sun, 27 Dec 2020 09:54:41 +0000
Message-ID: <107700.patch.d2da2cb5725c@nixpkgs.nixlore.dev>
In-Reply-To: <107700@nixpkgs.nixlore.dev>
References: <107700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107700/commits/d2da2cb5725cd18c82dbc9917af161a322cf001d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/KQuickImageEdit/default.nix     | 22 -------------------
 .../libraries/kquickimageedit/default.nix     | 19 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 20 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/libraries/KQuickImageEdit/default.nix
 create mode 100644 pkgs/development/libraries/kquickimageedit/default.nix

diff --git a/pkgs/development/libraries/KQuickImageEdit/default.nix b/pkgs/development/libraries/KQuickImageEdit/default.nix
deleted file mode 100644
index a62bf54df642..000000000000
--- a/pkgs/development/libraries/KQuickImageEdit/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv
-, fetchFromGitLab
-, extra-cmake-modules
-, qtbase
-, qtquickcontrols2
-}:
-
-stdenv.mkDerivation rec {
-  pname = "KQuickImageEditor";
-  version = "0.1";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "libraries";
-    repo = pname;
-    rev = version;
-    sha256 = "0krx9bq6nfmpjjangis8gaz8rx3z35f6m3cpsrcfdwpgpm22fqll";
-  };
-
-  nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [ qtbase qtquickcontrols2 ];
-}
diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
new file mode 100644
index 000000000000..f7cac0c03726
--- /dev/null
+++ b/pkgs/development/libraries/kquickimageedit/default.nix
@@ -0,0 +1,19 @@
+{ mkDerivation
+, fetchFromGitLab
+, extra-cmake-modules
+}:
+
+mkDerivation rec {
+  pname = "kquickimageeditor";
+  version = "0.1.2";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "libraries";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-4X3GO/NPzA3c9KiGIkznLHUjLfNNNnPXif7IFwY5dOM=";
+  };
+
+  nativeBuildInputs = [ extra-cmake-modules ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c57837e0381..cbf6b6c2bcd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15663,7 +15663,7 @@ in
 
     kreport = callPackage ../development/libraries/kreport { };
 
-    KQuickImageEdit = callPackage ../development/libraries/KQuickImageEdit { };
+    kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
 
     ldutils = callPackage ../development/libraries/ldutils { };
 
