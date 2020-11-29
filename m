From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hjson: fix wrapper
Date: Sun, 29 Nov 2020 21:01:12 +0000
Message-ID: <105398.patch.60d8c843d6d9@nixpkgs.nixlore.dev>
In-Reply-To: <105398@nixpkgs.nixlore.dev>
References: <105398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105398/commits/60d8c843d6d95284a2bb3b08c507fb197a35e6cd
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And add a basic import test with the standard hook.
---
 pkgs/development/python-modules/hjson/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/hjson/default.nix b/pkgs/development/python-modules/hjson/default.nix
index 6a86a2000d2c..13dce54b9c3a 100644
--- a/pkgs/development/python-modules/hjson/default.nix
+++ b/pkgs/development/python-modules/hjson/default.nix
@@ -1,6 +1,8 @@
 { stdenv
 , buildPythonPackage
 , fetchFromGitHub
+, pythonImportsCheckHook
+, makeWrapper
 }:
 
 buildPythonPackage rec {
@@ -15,6 +17,15 @@ buildPythonPackage rec {
     sha256 = "1jc7j790rcqnhbrfj4lhnz3f6768dc55aij840wmx16jylfqpc2n";
   };
 
+  nativeBuildInputs = [ makeWrapper pythonImportsCheckHook ];
+
+  pythonImportsCheck = [ "hjson" ];
+
+  postInstall = ''
+    rm $out/bin/hjson.cmd
+    wrapProgram $out/bin/hjson --set PYTHONPATH "$PYTHONPATH"
+  '';
+
   meta = with stdenv.lib; {
     description = "A user interface for JSON";
     homepage = "https://github.com/hjson/hjson-py";
