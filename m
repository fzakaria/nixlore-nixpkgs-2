From: "Roman Sharapov" <dev.Sharapov.Roman@dev.bwater.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempita: fix sources location for tempita Python lib
Date: Thu, 23 Jul 2020 20:06:59 +0000
Message-ID: <93719.patch.ead2d71ef546@nixpkgs.nixlore.dev>
In-Reply-To: <93719@nixpkgs.nixlore.dev>
References: <93719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93719/commits/ead2d71ef54604fca931269d4ce45d9346ce42d6
X-GitHub-Login: RomanSharapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the issues brought up in #79207 and finalizing the work
by specifying the correct location for what's look like an abandoned package.

Tempita is abandoned upstream (no release since 2013, website redirects to archive.org),
but sqlalchemy-migrate depends on it.
---
 .../python-modules/tempita/default.nix        | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
index a45edb8d2673..1bd23c88764d 100644
--- a/pkgs/development/python-modules/tempita/default.nix
+++ b/pkgs/development/python-modules/tempita/default.nix
@@ -1,20 +1,28 @@
-{ lib, buildPythonPackage, fetchFromGitHub, nose }:
+{ lib, buildPythonPackage, fetchFromBitbucket, isPy3k, nose }:
 
-buildPythonPackage {
-  version = "0.5.3-2016-09-28";
+buildPythonPackage rec {
   pname = "tempita";
+  version = "0.5.3";
 
-  src = fetchFromGitHub {
-    owner = "gjhiggins";
-    repo = "tempita";
-    rev = "47414a7c6e46a9a9afe78f0bce2ea299fa84d10";
-    sha256 = "0f33jjjs5rvp7ar2j6ggyfykcrsrn04jaqcq71qfvycf6b7nw3rn";
+  src = fetchFromBitbucket {
+    owner = "ianb";
+    repo = pname;
+    rev = "97392d008cc8";
+    sha256 = "10jz1n2qwz8vcfh68xya2jlazd7p9dn2790q4w0k5kagd4h25f07";
   };
 
   buildInputs = [ nose ];
 
+  # When this library is installed by pip, it runs 2to3 automatically to make it compatible with Python3.
+  # Nix doesn't follow the same approach and doesn't seem to respect setuptools build arguments `use_2to3=True`
+  # (see https://bitbucket.org/ianb/tempita/src/97392d008cc8819afb99583f4d40c18ab9990082/setup.py#lines-39),
+  # so we need to run this step manually before the build phase.
+  preBuild = lib.optionalString isPy3k ''
+    2to3 -w -n .
+  '';
+
   meta = {
-    homepage = "https://github.com/gjhiggins/tempita";
+    homepage = "https://bitbucket.org/ianb/tempita";
     description = "A very small text templating language";
     license = lib.licenses.mit;
   };
