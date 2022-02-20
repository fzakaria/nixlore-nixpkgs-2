From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] icnsutil: pull from the Python package set
Date: Sun, 20 Feb 2022 04:47:26 +0000
Message-ID: <161003.patch.1f59c76c66a9@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003/commits/1f59c76c66a946075b83195c55bae8938c303d05
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/icnsutil/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
index 2db713977d1f..05c24ec7c37e 100644
--- a/pkgs/development/python-modules/icnsutil/default.nix
+++ b/pkgs/development/python-modules/icnsutil/default.nix
@@ -1,9 +1,10 @@
 { lib
-, python3
+, python
 , fetchFromGitHub
+, buildPythonPackage
 }:
 
-python3.pkgs.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "icnsutil";
   version = "1.0.1";
 
@@ -17,8 +18,8 @@ python3.pkgs.buildPythonPackage rec {
   doCheck = true;
 
   checkPhase = ''
-    ${python3.interpreter} tests/test_icnsutil.py
-    ${python3.interpreter} tests/test_cli.py
+    ${python.interpreter} tests/test_icnsutil.py
+    ${python.interpreter} tests/test_cli.py
   '';
 
   meta = {
