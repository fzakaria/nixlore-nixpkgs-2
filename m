From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3.pkgs.bitarray: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:09 +0000
Message-ID: <150251.patch.52fee3b6dd67@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/52fee3b6dd67d016aee772ca9fe217bf79bf5f2e
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bitarray/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bitarray/default.nix b/pkgs/development/python-modules/bitarray/default.nix
index 43cc2dbd5bce..c5a4730c3bcb 100644
--- a/pkgs/development/python-modules/bitarray/default.nix
+++ b/pkgs/development/python-modules/bitarray/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , python
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "bitarray";
   version = "2.3.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f19c62425576d3d1821ed711b94d1a4e5ede8f05ca121e99b6d978ed49c7a765";
+  src = fetchFromGitHub {
+     owner = "ilanschnell";
+     repo = "bitarray";
+     rev = "2.3.4";
+     sha256 = "0jd5r8ggz870y3165b3p0na684g1jmf17gkfhl8fxw34hbvsmiwb";
   };
 
   checkPhase = ''
