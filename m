From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sigal: Only build with python at least at 3.6.0
Date: Sun, 24 May 2020 08:54:02 +0000
Message-ID: <88759.patch.9461646d670f@nixpkgs.nixlore.dev>
In-Reply-To: <88759@nixpkgs.nixlore.dev>
References: <88759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88759/commits/9461646d670fe7706feb9b4ac32bc3bcb43a3f77
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/sigal/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix          | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
index 1802eef54092..f77752fec06f 100644
--- a/pkgs/applications/misc/sigal/default.nix
+++ b/pkgs/applications/misc/sigal/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages, ffmpeg_3 }:
+{ lib, python3Packages, pythonAtLeast, ffmpeg }:
 
 python3Packages.buildPythonApplication rec {
   version = "2.0";
@@ -9,6 +9,8 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0ff8hpihbd30xjy155ksfpypjskilqg4zmyavgvpri8jaf1qpv89";
   };
 
+  disabled = pythonAtLeast "3.6.0";
+
   checkInputs = with python3Packages; [ pytest ];
   propagatedBuildInputs = with python3Packages; [
     jinja2
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ade00832674..5a5a0bc6bc92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6947,7 +6947,9 @@ in
 
   sieve-connect = callPackage ../applications/networking/sieve-connect {};
 
-  sigal = callPackage ../applications/misc/sigal { };
+  sigal = callPackage ../applications/misc/sigal {
+    inherit (python.passthru) pythonAtLeast;
+  };
 
   sigil = libsForQt514.callPackage ../applications/editors/sigil { };
 
