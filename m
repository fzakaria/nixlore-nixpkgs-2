From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.robomachine: fix tests by using pyparsing_2
Date: Thu, 07 Apr 2022 10:28:48 +0000
Message-ID: <167678.patch.9b4e15052e52@nixpkgs.nixlore.dev>
In-Reply-To: <167678@nixpkgs.nixlore.dev>
References: <167678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167678/commits/9b4e15052e52bd1e9292699d5fccea8d1ea1d44e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/mkorpela/RoboMachine/issues/28.
---
 pkgs/development/python-modules/robomachine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robomachine/default.nix b/pkgs/development/python-modules/robomachine/default.nix
index 4f5d44006c44..c6f6d0d7827f 100644
--- a/pkgs/development/python-modules/robomachine/default.nix
+++ b/pkgs/development/python-modules/robomachine/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchPypi, buildPythonPackage, pyparsing, robotframework, allpairspy }:
+{ lib, fetchPypi, buildPythonPackage, pyparsing_2, robotframework, allpairspy }:
 
 buildPythonPackage rec {
   pname = "RoboMachine";
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "4251d405759a38f1e665acc245dcbcdec319376718169a73c57560183370fe0e";
   };
 
-  propagatedBuildInputs = [ pyparsing robotframework allpairspy ];
+  propagatedBuildInputs = [ pyparsing_2 robotframework allpairspy ];
 
   # Remove Windows .bat files
   postInstall = ''
