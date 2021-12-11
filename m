From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3.pkgs.bracex: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:22 +0000
Message-ID: <150251.patch.2da232454b67@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/2da232454b672c057ce3b80e2c827405fe8f2888
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bracex/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bracex/default.nix b/pkgs/development/python-modules/bracex/default.nix
index 176385bceca3..c6c2f27fac97 100644
--- a/pkgs/development/python-modules/bracex/default.nix
+++ b/pkgs/development/python-modules/bracex/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, pytestCheckHook }:
+{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "bracex";
   version = "2.2.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1c8d1296e00ad9a91030ccb4c291f9e4dc7c054f12c707ba3c5ff3e9a81bcd21";
+  src = fetchFromGitHub {
+     owner = "facelessuser";
+     repo = "bracex";
+     rev = "2.2.1";
+     sha256 = "12894hxf9gr5v209xrrzz0rax3bb61q3pxqikppfnzn7b0q1mklk";
   };
 
   checkInputs = [ pytestCheckHook ];
