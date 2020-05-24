From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sigal: 2.0 -> 2.1
Date: Sun, 24 May 2020 08:54:03 +0000
Message-ID: <88759.patch.de9a31b44f64@nixpkgs.nixlore.dev>
In-Reply-To: <88759@nixpkgs.nixlore.dev>
References: <88759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88759/commits/de9a31b44f642518fdc06ab63ed61d3198bbffc9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/sigal/default.nix | 8 +++++---
 pkgs/top-level/all-packages.nix          | 4 +---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
index f77752fec06f..4e99aaf3adce 100644
--- a/pkgs/applications/misc/sigal/default.nix
+++ b/pkgs/applications/misc/sigal/default.nix
@@ -1,15 +1,15 @@
 { lib, python3Packages, pythonAtLeast, ffmpeg }:
 
 python3Packages.buildPythonApplication rec {
-  version = "2.0";
+  version = "2.1";
   pname   = "sigal";
 
   src = python3Packages.fetchPypi {
     inherit version pname;
-    sha256 = "0ff8hpihbd30xjy155ksfpypjskilqg4zmyavgvpri8jaf1qpv89";
+    sha256 = "1ddjijpdg0hk8xzqsgnxicivscyh9lz9cxikkxi8yr9hw2wgwjnm";
   };
 
-  disabled = pythonAtLeast "3.6.0";
+  disabled = python3Packages.pythonAtLeast "3.6.0";
 
   checkInputs = with python3Packages; [ pytest ];
   propagatedBuildInputs = with python3Packages; [
@@ -20,6 +20,8 @@ python3Packages.buildPythonApplication rec {
     clint
     click
     blinker
+    natsort
+    setuptools_scm
   ];
 
   makeWrapperArgs = [ "--prefix PATH : ${ffmpeg_3}/bin" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a5a0bc6bc92..3ade00832674 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6947,9 +6947,7 @@ in
 
   sieve-connect = callPackage ../applications/networking/sieve-connect {};
 
-  sigal = callPackage ../applications/misc/sigal {
-    inherit (python.passthru) pythonAtLeast;
-  };
+  sigal = callPackage ../applications/misc/sigal { };
 
   sigil = libsForQt514.callPackage ../applications/editors/sigil { };
 
