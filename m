From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tremc: fix crash with python 3.9
Date: Wed, 08 Sep 2021 14:19:11 +0000
Message-ID: <137107.patch.89aede0611c0@nixpkgs.nixlore.dev>
In-Reply-To: <137107@nixpkgs.nixlore.dev>
References: <137107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137107/commits/89aede0611c07844da135d16bbe6e3b6a5335e9c
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

base64.decodestring is no longer available in python 3.9. The issue in
tremc has long been fixed upstream, but no new release is available yet.
Fix it in nixpkgs collection by pulling a particular patch from the
unreleased version.
---
 pkgs/applications/networking/p2p/tremc/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index 3518c86790b7..953250d47451 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, python3Packages
+{ lib, stdenv, fetchFromGitHub, fetchpatch, python3Packages
 , x11Support ? !stdenv.isDarwin
 , xclip ? null
 , pbcopy ? null
@@ -21,6 +21,17 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1fqspp2ckafplahgba54xmx0sjidx1pdzyjaqjhz0ivh98dkx2n5";
   };
 
+  patches = [
+    # Remove when version >0.9.2 is released
+    (
+      fetchpatch {
+        url = "https://github.com/tremc/tremc/pull/61/commits/bdffff2bd76186a4e3488b83f719fc7f7e3362b6.patch";
+        sha256 = "1zip2skh22v0yyv2hmszxn5jshp9m1jpw0fsyfvmqfxzq7m3czy5";
+        name = "replace-decodestring-with-decodebytes.patch";
+      }
+    )
+  ];
+
   buildInputs = with python3Packages; [
     python
     wrapPython
