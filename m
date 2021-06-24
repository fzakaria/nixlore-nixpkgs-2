From: "Alex Eyre" <A.Eyre@sms.ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scli: pass python dependencies directly
Date: Thu, 24 Jun 2021 09:46:07 +0000
Message-ID: <128000.patch.10ced8afebd1@nixpkgs.nixlore.dev>
In-Reply-To: <128000@nixpkgs.nixlore.dev>
References: <128000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128000/commits/10ced8afebd1a99342775f9a58ea98f3c00f5084
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- avoid using with python3.pkgs
- change all-packages.nix line to reflect this
---
 pkgs/applications/misc/scli/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix         | 2 +-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
index 9694e9b69187..c12ddff05b03 100644
--- a/pkgs/applications/misc/scli/default.nix
+++ b/pkgs/applications/misc/scli/default.nix
@@ -1,12 +1,15 @@
 { lib
-, python3
+, pyqrcode
+, urwid
+, urwid-readline
 , fetchFromGitHub
 , dbus
 , signal-cli
 , xclip
+, buildPythonApplication
 }:
 
-python3.pkgs.buildPythonApplication rec {
+buildPythonApplication rec {
   pname = "scli";
   version = "0.6.3";
 
@@ -17,7 +20,7 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-QGVBJKTBo2RckGwW1deM2toRPT73PYDLvr7YVepkQvg=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = [
     pyqrcode
     urwid
     urwid-readline
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfab369f6a33..c2858410432d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26610,7 +26610,7 @@ in
 
   scite = callPackage ../applications/editors/scite { };
 
-  scli = callPackage ../applications/misc/scli { };
+  scli = with python3Packages; callPackage ../applications/misc/scli { };
 
   scribus = callPackage ../applications/office/scribus {
     inherit (gnome2) libart_lgpl;
