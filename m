From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tcl8.7/tk8.7: init at a5
Date: Sun, 21 May 2023 12:58:21 +0000
Message-ID: <233229.patch.98d4380bb16d@nixpkgs.nixlore.dev>
In-Reply-To: <233229@nixpkgs.nixlore.dev>
References: <233229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233229/commits/98d4380bb16d9e01e78dcbad9e078353fd5a9815
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/8.7.nix     | 13 ++++++++
 .../libraries/tcl-fcgi/default.nix            | 31 -------------------
 pkgs/development/libraries/tk/8.7.nix         | 17 ++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 4 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/interpreters/tcl/8.7.nix
 delete mode 100644 pkgs/development/libraries/tcl-fcgi/default.nix
 create mode 100644 pkgs/development/libraries/tk/8.7.nix

diff --git a/pkgs/development/interpreters/tcl/8.7.nix b/pkgs/development/interpreters/tcl/8.7.nix
new file mode 100644
index 000000000000..cdf7cc38eb5c
--- /dev/null
+++ b/pkgs/development/interpreters/tcl/8.7.nix
@@ -0,0 +1,13 @@
+{ callPackage, fetchurl, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  release = "8.7";
+  version = "${release}a5";
+
+  # Note: when updating, the hash in pkgs/development/libraries/tk/8.6.nix must also be updated!
+
+  src = fetchurl {
+    url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
+    sha256 = "sha256-igGFio6KuBL6p6qa+NzBwBiRvp1pVUsBeKQja6HAofA=";
+  };
+})
diff --git a/pkgs/development/libraries/tcl-fcgi/default.nix b/pkgs/development/libraries/tcl-fcgi/default.nix
deleted file mode 100644
index 2598837a9679..000000000000
--- a/pkgs/development/libraries/tcl-fcgi/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, fetchFromGitHub, tcl, tclx }:
-
-tcl.mkTclDerivation rec {
-  pname = "tcl-fcgi";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "mpcjanssen";
-    repo = "tcl-fcgi";
-    rev = "HEAD";
-    sha256 = "sha256-RLuV4ARmGWCJTmhs7DbMWENQGj3d5ZXWb821WrgG0qA=";
-  };
-
-  buildInputs = [
-    tclx
-  ];
-
-  unpackPhase = ''
-    mkdir -p $out/lib/tcl-fcgi
-    cp -r $src/tcl-src/* $out/lib/tcl-fcgi/
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/${src.owner}/${src.repo}";
-    description = "Tcl interface for the FastCGI protocol";
-    license = licenses.bsd2;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ nat-418 ];
-  };
-}
-
diff --git a/pkgs/development/libraries/tk/8.7.nix b/pkgs/development/libraries/tk/8.7.nix
new file mode 100644
index 000000000000..429ae68c30c3
--- /dev/null
+++ b/pkgs/development/libraries/tk/8.7.nix
@@ -0,0 +1,17 @@
+{ lib
+, stdenv
+, callPackage
+, fetchurl
+, fetchpatch
+, tcl
+, ...
+} @ args:
+
+callPackage ./generic.nix (args // {
+
+  src = fetchurl {
+    url = "mirror://sourceforge/tcl/tk${tcl.version}-src.tar.gz";
+    sha256 = "sha256-UiioGHp/cPoHke8Pl1Jw8Gi6lVf1dFb1HrAtnU6jEoI=";
+  };
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 737aca5945bf..ef9534432d9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24071,8 +24071,6 @@ with pkgs;
 
   tclx = callPackage ../development/libraries/tclx { };
 
-  tcl-fcgi = callPackage ../development/libraries/tcl-fcgi { };
-
   tdb = callPackage ../development/libraries/tdb { };
 
   tdlib = callPackage ../development/libraries/tdlib { };
@@ -24127,6 +24125,7 @@ with pkgs;
 
   tk-8_6 = callPackage ../development/libraries/tk/8.6.nix { };
   tk-8_5 = callPackage ../development/libraries/tk/8.5.nix { tcl = tcl-8_5; };
+  tk-8_7 = callPackage ../development/libraries/tk/8.7.nix { tcl = tcl-8_7; };
 
   tkimg = callPackage ../development/libraries/tkimg { };
 
