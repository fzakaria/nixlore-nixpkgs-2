From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.timetagger: disable tests on python versions older than 3.10
Date: Tue, 25 Jan 2022 22:11:58 +0000
Message-ID: <156774.patch.f356f6880905@nixpkgs.nixlore.dev>
In-Reply-To: <156774@nixpkgs.nixlore.dev>
References: <156774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156774/commits/f356f688090582d2b64008b1ede9af982f9cb865
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timetagger/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index c41952f85424..1b1460ae0e05 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -3,6 +3,8 @@
 , fetchFromGitHub
 , pytestCheckHook
 , requests
+, pytest
+, pythonOlder
 }:
 
 python3Packages.buildPythonPackage rec {
@@ -33,8 +35,12 @@ python3Packages.buildPythonPackage rec {
   checkInputs = [
     pytestCheckHook
     requests
+    pytest
   ];
 
+  # fails with `No module named pytest` on python version 3.10
+  doCheck = pythonOlder "3.10";
+
   meta = with lib; {
     homepage = "https://timetagger.app";
     license = licenses.gpl3;
