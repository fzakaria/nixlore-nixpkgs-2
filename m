From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tautulli: 2.2.4 -> 2.6.1
Date: Wed, 14 Oct 2020 20:25:20 +0000
Message-ID: <100518.patch.7376de608bf3@nixpkgs.nixlore.dev>
In-Reply-To: <100518@nixpkgs.nixlore.dev>
References: <100518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100518/commits/7376de608bf3e2790561b806977d4f5f5107d8bc
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tautulli/default.nix | 14 +++++++-------
 pkgs/top-level/all-packages.nix   |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
index 1fbf94beb18b..72dfbe2cee25 100644
--- a/pkgs/servers/tautulli/default.nix
+++ b/pkgs/servers/tautulli/default.nix
@@ -1,18 +1,18 @@
-{stdenv, fetchFromGitHub, python }:
+{stdenv, fetchFromGitHub, python3 }:
 
 stdenv.mkDerivation rec {
-  version = "2.2.4";
+  version = "2.6.1";
   pname = "Tautulli";
 
-  pythonPath = [ python.pkgs.setuptools ];
-  buildInputs = [ python.pkgs.setuptools ];
-  nativeBuildInputs = [ python.pkgs.wrapPython ];
+  pythonPath = [ python3.pkgs.setuptools ];
+  buildInputs = [ python3.pkgs.setuptools ];
+  nativeBuildInputs = [ python3.pkgs.wrapPython ];
 
   src = fetchFromGitHub {
     owner = "Tautulli";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0yg7r7yscx6jbs1lnl9nbax3v9r6ppvhr4igdm3gbvd2803j8fs7";
+    sha256 = "0zpvwcvc473c16zkfvddhsjvhqv17kz0l0a701m365s6xch5ayj0";
   };
 
   buildPhase = ":";
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
     # Remove superfluous Python checks from main script;
     # prepend shebang
-    echo "#!${python.interpreter}" > $out/Tautulli.py
+    echo "#!${python3.interpreter}" > $out/Tautulli.py
     tail -n +7 Tautulli.py >> $out/Tautulli.py
 
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e32adfa668b..15dd4c92fd41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6512,7 +6512,7 @@ in
 
   tab = callPackage ../tools/text/tab { };
 
-  tautulli = callPackage ../servers/tautulli { python = python2; };
+  tautulli = callPackage ../servers/tautulli { };
 
   ploticus = callPackage ../tools/graphics/ploticus {
     libpng = libpng12;
