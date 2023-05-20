From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pydbus: disable
Date: Sat, 20 May 2023 15:02:49 +0000
Message-ID: <233034.patch.48cfede24f64@nixpkgs.nixlore.dev>
In-Reply-To: <233034@nixpkgs.nixlore.dev>
References: <233034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233034/commits/48cfede24f643b99de61ac1ad1958a71df5e1de9
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydbus/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydbus/default.nix b/pkgs/development/python-modules/pydbus/default.nix
index f9a3e7f5ccb6..e804b2c85998 100644
--- a/pkgs/development/python-modules/pydbus/default.nix
+++ b/pkgs/development/python-modules/pydbus/default.nix
@@ -1,9 +1,13 @@
-{ lib, buildPythonPackage, fetchPypi, pygobject3 }:
+{ lib, buildPythonPackage, fetchPypi, pygobject3, pythonAtLeast }:
 
 buildPythonPackage rec {
   pname = "pydbus";
   version = "0.6.0";
 
+  # Python 3.11 changed the API of the `inspect` module and pydbus was never
+  # updated to adapt; last commit was in 2018.
+  disabled = pythonAtLeast "3.11";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "0b0gipvz7vcfa9ddmwq2jrx16d4apb0hdnl5q4i3h8jlzwp1c1s2";
