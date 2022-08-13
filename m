From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.Kajiki: disable tests to fix build
Date: Sat, 13 Aug 2022 02:13:18 +0000
Message-ID: <186367.patch.82e5b1586dd5@nixpkgs.nixlore.dev>
In-Reply-To: <186367@nixpkgs.nixlore.dev>
References: <186367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186367/commits/82e5b1586dd5bba654f30456633d7387d9b68d46
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the latest version, no more tests are packaged in the archive on
PyPI, so we need to disable the check phase for the build to pass.
---
 pkgs/development/python-modules/kajiki/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kajiki/default.nix b/pkgs/development/python-modules/kajiki/default.nix
index 5a2829de0520..6270e69a0d68 100644
--- a/pkgs/development/python-modules/kajiki/default.nix
+++ b/pkgs/development/python-modules/kajiki/default.nix
@@ -4,7 +4,6 @@
 , babel
 , pytz
 , nine
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -17,7 +16,13 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ babel pytz nine ];
-  checkInputs = [ pytestCheckHook ];
+
+  # Since the following commit included in version 0.9.1+, no tests are present
+  # in the archive on PyPI.
+  #
+  #   https://github.com/jackrosenthal/kajiki/commit/fe97577d99d670fa5e43701f0a415d247316177b
+  #
+  doCheck = false;
 
   meta = with lib; {
     description = "Kajiki provides fast well-formed XML templates";
