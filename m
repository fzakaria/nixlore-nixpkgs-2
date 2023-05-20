From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pygpgme: disable
Date: Sat, 20 May 2023 15:10:03 +0000
Message-ID: <233036.patch.e32dd6455862@nixpkgs.nixlore.dev>
In-Reply-To: <233036@nixpkgs.nixlore.dev>
References: <233036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233036/commits/e32dd64558621ed1291038d81cc1cf6e28af6a02
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pygpgme/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygpgme/default.nix b/pkgs/development/python-modules/pygpgme/default.nix
index 29be02751bb2..ea6364f1125b 100644
--- a/pkgs/development/python-modules/pygpgme/default.nix
+++ b/pkgs/development/python-modules/pygpgme/default.nix
@@ -1,10 +1,18 @@
-{ lib, buildPythonPackage, fetchurl, isPyPy
-, gpgme }:
+{ lib
+, buildPythonPackage
+, fetchurl
+, gpgme
+, isPyPy
+, pythonAtLeast
+}:
 
 buildPythonPackage rec {
   version = "0.3";
   pname = "pygpgme";
-  disabled = isPyPy;
+
+  # Native code doesn't compile against the C API of Python 3.11:
+  # https://bugs.launchpad.net/pygpgme/+bug/1996122
+  disabled = isPyPy || pythonAtLeast "3.11";
 
   src = fetchurl {
     url = "https://launchpad.net/pygpgme/trunk/${version}/+download/${pname}-${version}.tar.gz";
