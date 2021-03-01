From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.w3lib: Fix build failure with Python 3.8.8
Date: Mon, 01 Mar 2021 19:56:04 +0000
Message-ID: <114778.patch.9e18a6780f6a@nixpkgs.nixlore.dev>
In-Reply-To: <114778@nixpkgs.nixlore.dev>
References: <114778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114778/commits/9e18a6780f6a7f929a38bbf1391fd30ca85c0d10
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Python 3.6.13, 3.7.10, 3.8.8, and 3.9.2, urllib.parse.parse_qsl no
longer treats ; as a separator by default to fix CVE-2021-23336
(https://bugs.python.org/issue42967). This broke one of the tests for
w3lib (https://github.com/scrapy/w3lib/issues/164).

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/python-modules/w3lib/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/w3lib/default.nix b/pkgs/development/python-modules/w3lib/default.nix
index 0c80423e36a2..e49202184b0b 100644
--- a/pkgs/development/python-modules/w3lib/default.nix
+++ b/pkgs/development/python-modules/w3lib/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , six
 , pytest
+, fetchpatch
 }:
 
 buildPythonPackage rec {
@@ -14,6 +15,14 @@ buildPythonPackage rec {
     sha256 = "1pv02lvvmgz2qb61vz1jkjc04fgm4hpfvaj5zm4i3mjp64hd1mha";
   };
 
+  patches = [
+    # Remove test broken by Python CVE-2021-23336 fix
+    (fetchpatch {
+      url = "https://github.com/scrapy/w3lib/pull/165/commits/78054f19bfe20555792b0f336b423921fe88b994.patch";
+      sha256 = "1fb40gk2dk6rlap7nxm5sii3id054plx0yq2gkzcs10gpv1a8vpc";
+    })
+  ];
+
   buildInputs = [ six pytest ];
 
   meta = with lib; {
