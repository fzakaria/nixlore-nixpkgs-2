From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.autograd: add format
Date: Sat, 24 Jun 2023 21:23:28 +0000
Message-ID: <239642.patch.8d91a0befc4c@nixpkgs.nixlore.dev>
In-Reply-To: <239642@nixpkgs.nixlore.dev>
References: <239642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239642/commits/8d91a0befc4cd82508d4d8a01be6f24cab79d56f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autograd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/autograd/default.nix b/pkgs/development/python-modules/autograd/default.nix
index 45e45300128e..26f636e85bf0 100644
--- a/pkgs/development/python-modules/autograd/default.nix
+++ b/pkgs/development/python-modules/autograd/default.nix
@@ -3,11 +3,15 @@
 , fetchPypi
 , numpy
 , future
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "autograd";
   version = "1.6.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
