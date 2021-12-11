From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3.pkgs.bitcoin-price-api: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:10 +0000
Message-ID: <150251.patch.6c67eaa488c8@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/6c67eaa488c849665ecf8f5e93000b65ab98a0aa
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/bitcoin-price-api/default.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bitcoin-price-api/default.nix b/pkgs/development/python-modules/bitcoin-price-api/default.nix
index c9d317a81c3c..f8f956158e14 100644
--- a/pkgs/development/python-modules/bitcoin-price-api/default.nix
+++ b/pkgs/development/python-modules/bitcoin-price-api/default.nix
@@ -1,13 +1,15 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib, buildPythonPackage, fetchFromGitHub
 , python-dateutil, requests }:
 
 buildPythonPackage rec {
   pname = "bitcoin-price-api";
   version = "0.0.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "bc68076f9632aaa9a8009d916d67a709c1e045dd904cfc7a3e8be33960d32029";
+  src = fetchFromGitHub {
+     owner = "dursk";
+     repo = "bitcoin-price-api";
+     rev = "v0.0.4";
+     sha256 = "1fjigd0v9r7hnjdnpyslzy1hh5njjqsbj2k5xy812x0j4pkbyqra";
   };
 
   propagatedBuildInputs = [ python-dateutil requests ];
