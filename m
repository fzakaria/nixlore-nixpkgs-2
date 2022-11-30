From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skein: add test
Date: Wed, 30 Nov 2022 08:45:38 +0000
Message-ID: <203726.patch.6c2861f47a8f@nixpkgs.nixlore.dev>
In-Reply-To: <203726@nixpkgs.nixlore.dev>
References: <203726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203726/commits/6c2861f47a8f4cc14c234fae8dd1524f158b7443
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skein/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
index 5b486e0163cc..bf015a6735ec 100644
--- a/pkgs/development/python-modules/skein/default.nix
+++ b/pkgs/development/python-modules/skein/default.nix
@@ -10,6 +10,7 @@
 , hadoop
 , pytestCheckHook
 , python
+, runCommand
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,12 @@ buildPythonPackage rec {
     "test_cli"
   ];
 
+  passthru.tests.smokeTest = runCommand "${pname}-client-test" { } ''
+    mkdir /tmp/home
+    export HOME=/tmp/home
+    ${python.withPackages (p: [p.skein])}/bin/python -c "import skein; skein.Client()"
+  '';
+
   meta = with lib; {
     homepage = "https://jcristharif.com/skein";
     description = "A tool and library for easily deploying applications on Apache YARN";
