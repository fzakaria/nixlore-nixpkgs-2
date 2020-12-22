From: "Elliot Cameron" <eacameron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-gnupg: Patch to fix tests on some systems
Date: Tue, 22 Dec 2020 18:50:52 +0000
Message-ID: <107418.patch.6e680ab28888@nixpkgs.nixlore.dev>
In-Reply-To: <107418@nixpkgs.nixlore.dev>
References: <107418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107418/commits/6e680ab28888b06dce44aee356aa945fa2261030
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason /etc/foo is writable during the nix build on some
systems. I've observed it on an aarch64 Ubuntu 18.04 system.

This patch is also filed as an issues against the upstream package
so once it lands we can remove it here.
---
 .../python-modules/python-gnupg/default.nix       | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-gnupg/default.nix b/pkgs/development/python-modules/python-gnupg/default.nix
index 3dd44a72ea46..23cbc5345a19 100644
--- a/pkgs/development/python-modules/python-gnupg/default.nix
+++ b/pkgs/development/python-modules/python-gnupg/default.nix
@@ -1,16 +1,25 @@
-{ stdenv, buildPythonPackage, fetchPypi, gnupg }:
+{ stdenv, buildPythonPackage, fetchpatch, fetchPypi, gnupg }:
 
 buildPythonPackage rec {
   pname   = "python-gnupg";
-  version = "0.4.6";
+  version = "0.4.6"; # Please remove the patch below when >0.4.6
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "3aa0884b3bd414652c2385b9df39e7b87272c2eca1b8fcc3089bc9e58652019a";
   };
 
+  patches = [
+  ] ++ stdenv.lib.optionals (let cutoff = "0.4.6"; in version == cutoff || stdenv.lib.versionOlder version cutoff) [
+    # Remove on next version bump
+    (fetchpatch {
+      url = "https://bitbucket.org/vinay.sajip/python-gnupg/commits/443fc58ed3ce5ea928d90c16d6cfac25e40c05ba/raw";
+      sha256 = "1ppbg944227nj6yylhcxfr6bdrlhzripahmjh1a0c63vxzrcwg4m";
+    })
+  ];
+
   # Let's make the library default to our gpg binary
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace gnupg.py \
     --replace "gpgbinary='gpg'" "gpgbinary='${gnupg}/bin/gpg'"
     substituteInPlace test_gnupg.py \
