From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.et_xmlfile: disable on unsupported releases
Date: Sun, 09 Apr 2023 08:03:35 +0000
Message-ID: <225384.patch.b5f5ba93d6b2@nixpkgs.nixlore.dev>
In-Reply-To: <225384@nixpkgs.nixlore.dev>
References: <225384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225384/commits/b5f5ba93d6b299114d6a55a045737aaeb7e2c89f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/et_xmlfile/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/et_xmlfile/default.nix b/pkgs/development/python-modules/et_xmlfile/default.nix
index 0d04e264c389..88028bae07e3 100644
--- a/pkgs/development/python-modules/et_xmlfile/default.nix
+++ b/pkgs/development/python-modules/et_xmlfile/default.nix
@@ -3,11 +3,15 @@
 , fetchPypi
 , lxml
 , pytest
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "et-xmlfile";
   version = "1.0.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "et_xmlfile";
