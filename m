From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.contextlib2: disable
Date: Fri, 19 May 2023 02:58:05 +0000
Message-ID: <232738.patch.8328c914e9c6@nixpkgs.nixlore.dev>
In-Reply-To: <232738@nixpkgs.nixlore.dev>
References: <232738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232738/commits/8328c914e9c628d5ab823e0d891aa436dae7fd64
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/contextlib2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/contextlib2/default.nix b/pkgs/development/python-modules/contextlib2/default.nix
index b5ea34675f69..19c26dbdd21c 100644
--- a/pkgs/development/python-modules/contextlib2/default.nix
+++ b/pkgs/development/python-modules/contextlib2/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , python
+, pythonAtLeast
 , pythonOlder
 , unittestCheckHook
 }:
@@ -11,7 +12,9 @@ buildPythonPackage rec {
   version = "21.6.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  # Python 3.11 not currently supported
+  # https://github.com/jazzband/contextlib2/issues/43
+  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";
 
   src = fetchPypi {
     inherit pname version;
