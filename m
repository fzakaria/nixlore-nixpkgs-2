From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] base58: Version bump
Date: Thu, 28 May 2020 18:04:49 +0000
Message-ID: <89119.patch.569a354a380c@nixpkgs.nixlore.dev>
In-Reply-To: <89119@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119/commits/569a354a380cbb1fb385d725b508a9e7c5b5d73e
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/base58/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
index 8f26a3340a7a..4deb2abf25e8 100644
--- a/pkgs/development/python-modules/base58/default.nix
+++ b/pkgs/development/python-modules/base58/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, fetchPypi, buildPythonPackage, pytest, pyhamcrest }:
+{ stdenv, fetchPypi, isPy27, buildPythonPackage, pytest, pyhamcrest }:
 
 buildPythonPackage rec {
   pname = "base58";
-  version = "1.0.3";
+  version = "2.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9a793c599979c497800eb414c852b80866f28daaed5494703fc129592cc83e60";
+    sha256 = "0zhp8iwgiapaqwpy67agzfg1lwnj59zi61s3cgfm5p0pp6l88df8";
   };
 
   checkInputs = [ pytest pyhamcrest ];
@@ -14,6 +14,8 @@ buildPythonPackage rec {
     pytest
   '';
 
+  disabled = isPy27;
+
   meta = with stdenv.lib; {
     description = "Base58 and Base58Check implementation";
     homepage = "https://github.com/keis/base58";
