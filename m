From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.celery-types: add homepage
Date: Tue, 08 Aug 2023 10:45:49 +0000
Message-ID: <247917.patch.26eb7ba4f9bb@nixpkgs.nixlore.dev>
In-Reply-To: <247917@nixpkgs.nixlore.dev>
References: <247917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247917/commits/26eb7ba4f9bb812b77e754c6f77081c9cac4391b
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/celery-types/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/celery-types/default.nix b/pkgs/development/python-modules/celery-types/default.nix
index afa96788b4ef..753d7fcc677b 100644
--- a/pkgs/development/python-modules/celery-types/default.nix
+++ b/pkgs/development/python-modules/celery-types/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , poetry-core
+, pythonOlder
 , typing-extensions
 }:
 
@@ -10,6 +11,8 @@ buildPythonPackage rec {
   version = "0.19.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.10";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-1OLUJxsuxG/sCKDxKiU4i7o5HyaJdIW8rPo8UofMI28=";
@@ -32,6 +35,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "PEP-484 stubs for Celery";
+    homepage = "https://github.com/sbdchd/celery-types";
     license = licenses.mit;
     maintainers = with maintainers; [ elohmeier ];
   };
