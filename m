From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.mockupdb: Enable more tests
Date: Sat, 20 Aug 2022 11:09:24 +0000
Message-ID: <187584.patch.7132cb072286@nixpkgs.nixlore.dev>
In-Reply-To: <187584@nixpkgs.nixlore.dev>
References: <187584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187584/commits/7132cb072286b3bc5d7348c3ba8a0e6d1dd23c84
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mockupdb/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mockupdb/default.nix b/pkgs/development/python-modules/mockupdb/default.nix
index 47107f0617be..b2af899b9b19 100644
--- a/pkgs/development/python-modules/mockupdb/default.nix
+++ b/pkgs/development/python-modules/mockupdb/default.nix
@@ -1,5 +1,8 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib
+, buildPythonPackage
+, fetchPypi
 , pymongo
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -13,6 +16,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pymongo ];
 
+  checkInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "mockupdb" ];
 
   meta = with lib; {
