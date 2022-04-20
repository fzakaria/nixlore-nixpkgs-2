From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python3Packages.python-vagrant: use pyproject format
Date: Wed, 20 Apr 2022 01:19:27 +0000
Message-ID: <169382.patch.a6b4d66b773c@nixpkgs.nixlore.dev>
In-Reply-To: <169382@nixpkgs.nixlore.dev>
References: <169382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169382/commits/a6b4d66b773cf040ce5a0980aa11e4457df44548
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-vagrant/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-vagrant/default.nix b/pkgs/development/python-modules/python-vagrant/default.nix
index 694df9918e19..9984931e3a98 100644
--- a/pkgs/development/python-modules/python-vagrant/default.nix
+++ b/pkgs/development/python-modules/python-vagrant/default.nix
@@ -3,6 +3,7 @@
 buildPythonPackage rec {
   version = "1.0.0";
   pname = "python-vagrant";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
@@ -12,6 +13,10 @@ buildPythonPackage rec {
   # The tests try to connect to qemu
   doCheck = false;
 
+  pythonImportsCheck = [
+    "vagrant"
+  ];
+
   meta = {
     description = "Python module that provides a thin wrapper around the vagrant command line executable";
     homepage = "https://github.com/todddeluca/python-vagrant";
