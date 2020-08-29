From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.tldextract: add missing setuptools_scm dependency
Date: Sat, 29 Aug 2020 13:52:31 +0000
Message-ID: <96607.patch.0851dc6bc023@nixpkgs.nixlore.dev>
In-Reply-To: <96607@nixpkgs.nixlore.dev>
References: <96607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96607/commits/0851dc6bc0238250c83e20b0fa0ce2a97822238d
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tldextract/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index 8be197e5ca58..b7df857533a0 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchPypi, buildPythonPackage
+{ lib, fetchPypi, buildPythonPackage, setuptools_scm
 , requests, requests-file, idna, pytest
 , responses
 }:
@@ -14,6 +14,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ requests requests-file idna ];
   checkInputs = [ pytest responses ];
+  nativeBuildInputs = [ setuptools_scm ];
 
   meta = {
     homepage = "https://github.com/john-kurkowski/tldextract";
