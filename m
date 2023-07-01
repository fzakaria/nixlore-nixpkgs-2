From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] diffoscope: switch to python3.pkgs
Date: Sat, 01 Jul 2023 08:18:23 +0000
Message-ID: <240865.patch.569e52ad024f@nixpkgs.nixlore.dev>
In-Reply-To: <240865@nixpkgs.nixlore.dev>
References: <240865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240865/commits/569e52ad024f83ebac2522d2ec9f99e57f1bb09e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/diffoscope/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index acd940c60a59..771344714fad 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -56,7 +56,7 @@
 , pgpdump
 , poppler_utils
 , procyon
-, python3Packages
+, python3
 , qemu
 , R
 , radare2
@@ -77,7 +77,7 @@
 }:
 
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
-python3Packages.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
   version = "233";
 
@@ -155,7 +155,7 @@ python3Packages.buildPythonApplication rec {
     zip
     zstd
   ]
-  ++ (with python3Packages; [
+  ++ (with python3.pkgs; [
     argcomplete
     debian
     defusedxml
@@ -203,7 +203,7 @@ python3Packages.buildPythonApplication rec {
       wabt
       xmlbeans
     ]
-    ++ (with python3Packages; [
+    ++ (with python3.pkgs; [
       androguard
       binwalk
       guestfs
@@ -218,7 +218,7 @@ python3Packages.buildPythonApplication rec {
     ++ lib.optionals enableUnfree [ apktool ]
   ));
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
   ] ++ pythonPath;
 
