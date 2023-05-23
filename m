From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.macfsevents: add pythonImportsCheck and changelog
Date: Tue, 23 May 2023 23:40:36 +0000
Message-ID: <233700.patch.ab24f8420985@nixpkgs.nixlore.dev>
In-Reply-To: <233700@nixpkgs.nixlore.dev>
References: <233700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233700/commits/ab24f8420985bf3515fdce755821d1677bf3ac2b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/macfsevents/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/macfsevents/default.nix b/pkgs/development/python-modules/macfsevents/default.nix
index 485bdf2dd7df..aa65bb91bad0 100644
--- a/pkgs/development/python-modules/macfsevents/default.nix
+++ b/pkgs/development/python-modules/macfsevents/default.nix
@@ -1,4 +1,9 @@
-{ lib, buildPythonPackage, fetchPypi, CoreFoundation, CoreServices }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, CoreFoundation
+, CoreServices
+}:
 
 buildPythonPackage rec {
   pname = "MacFSEvents";
@@ -14,9 +19,12 @@ buildPythonPackage rec {
   # Some tests fail under nix build directory
   doCheck = false;
 
+  pythonImportsCheck = [ "fsevents" ];
+
   meta = with lib; {
-    homepage = "https://github.com/malthe/macfsevents";
     description = "Thread-based interface to file system observation primitives";
+    homepage = "https://github.com/malthe/macfsevents";
+    changelog = "https://github.com/malthe/macfsevents/blob/${version}/CHANGES.rst";
     license = licenses.bsd2;
     maintainers = [ maintainers.marsam ];
     platforms = platforms.darwin;
