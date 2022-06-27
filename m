From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] cfm: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:48 +0000
Message-ID: <179279.patch.fb89bc5fca01@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/fb89bc5fca012787bfc9396ea5a5b6d61b3b8e1f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/cfm/default.nix             | 29 +++++++++++++++++++
 pkgs/applications/misc/cfm/default.nix        | 26 -----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 30 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/applications/file-managers/cfm/default.nix
 delete mode 100644 pkgs/applications/misc/cfm/default.nix

diff --git a/pkgs/applications/file-managers/cfm/default.nix b/pkgs/applications/file-managers/cfm/default.nix
new file mode 100644
index 000000000000..0955403e7eb8
--- /dev/null
+++ b/pkgs/applications/file-managers/cfm/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cfm";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "willeccles";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-uXL0RO9P+NYSZ0xCv91KzjHOJJI500YUT8IJkFS86pE=";
+  };
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "PREFIX="
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/willeccles/cfm";
+    description = "Simple and fast TUI file manager with no dependencies";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ lom ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/misc/cfm/default.nix b/pkgs/applications/misc/cfm/default.nix
deleted file mode 100644
index 4e56f376c806..000000000000
--- a/pkgs/applications/misc/cfm/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "cfm";
-  version = "0.6.6";
-
-  src = fetchFromGitHub {
-    owner = "willeccles";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-uXL0RO9P+NYSZ0xCv91KzjHOJJI500YUT8IJkFS86pE=";
-  };
-
-  makeFlags = [
-    "DESTDIR=${placeholder "out"}"
-    "PREFIX="
-  ];
-
-  meta = with lib; {
-    description = "Simple and fast TUI file manager with no dependencies";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ lom ];
-    homepage = "https://github.com/willeccles/cfm";
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 233ae5c9a2bd..963a2a02f5e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3041,7 +3041,7 @@ with pkgs;
 
   cfdyndns = callPackage ../applications/networking/dyndns/cfdyndns { };
 
-  cfm = callPackage ../applications/misc/cfm { };
+  cfm = callPackage ../applications/file-managers/cfm { };
 
   charliecloud = callPackage ../applications/virtualization/charliecloud { };
 
