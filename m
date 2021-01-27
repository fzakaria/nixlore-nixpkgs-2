From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "pythonPackages.pycryptopp: do not run tests"
Date: Wed, 27 Jan 2021 13:24:41 +0000
Message-ID: <110935.patch.0b682c3227c4@nixpkgs.nixlore.dev>
In-Reply-To: <110935@nixpkgs.nixlore.dev>
References: <110935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110935/commits/0b682c3227c4fb8e495f898357693be0a4ff946f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 818f0831c4af11280de04c1e8257b289deab86bd.

See https://github.com/NixOS/nixpkgs/pull/110795#issuecomment-768279317.
---
 pkgs/development/python-modules/pycryptopp/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptopp/default.nix b/pkgs/development/python-modules/pycryptopp/default.nix
index cf0a30f0e596..25ac99082c0a 100644
--- a/pkgs/development/python-modules/pycryptopp/default.nix
+++ b/pkgs/development/python-modules/pycryptopp/default.nix
@@ -34,8 +34,6 @@ buildPythonPackage rec {
 
   buildInputs = [ setuptoolsDarcs darcsver pkgs.cryptopp ];
 
-  doCheck = false;
-
   meta = with stdenv.lib; {
     homepage = "https://tahoe-lafs.org/trac/pycryptopp";
     description = "Python wrappers for the Crypto++ library";
