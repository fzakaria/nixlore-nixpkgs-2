From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setuptools: 47.3.1 -> 50.3.2
Date: Tue, 01 Dec 2020 07:17:53 +0000
Message-ID: <105548.patch.1b180e46206f@nixpkgs.nixlore.dev>
In-Reply-To: <105548@nixpkgs.nixlore.dev>
References: <105548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105548/commits/1b180e46206fa3e88fddfa6c9f9c60b46aa706ba
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reveals there's upstream work to be done for reproducibility
---
 .../development/python-modules/setuptools/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 54eacea892ef..3e172c5aeb54 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "setuptools";
-  version = "47.3.1";
+  version = "50.3.2";
 
   # Create an sdist of setuptools
   sdist = stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ let
       owner = "pypa";
       repo = pname;
       rev = "v${version}";
-      sha256 = "0sy3p4ibgqx67hzn1f254jh8070a8kl9g2la62p3c74k2x7p0r7f";
+      sha256 = "1cvjmxvf4p7ixcdxky9jdnvr9fab2pbriqr5bpjcgjh6pj1x42ni";
       name = "${pname}-${version}-source";
     };
 
@@ -34,16 +34,11 @@ let
     buildPhase = ''
       ${python.pythonForBuild.interpreter} bootstrap.py
       ${python.pythonForBuild.interpreter} setup.py sdist --formats=gztar
-
-      # Here we untar the sdist and retar it in order to control the timestamps
-      # of all the files included
-      tar -xzf dist/${pname}-${version}.post0.tar.gz -C dist/
-      tar -czf dist/${name} -C dist/ --mtime="@$SOURCE_DATE_EPOCH"  ${pname}-${version}.post0
     '';
 
     installPhase = ''
       echo "Moving sdist..."
-      mv dist/${name} $out
+      mv dist/${pname}-${version}.post0.tar.gz $out
     '';
   };
 in buildPythonPackage rec {
