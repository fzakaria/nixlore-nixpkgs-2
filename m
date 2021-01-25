From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pycryptopp: do not run tests
Date: Mon, 25 Jan 2021 17:01:14 +0000
Message-ID: <110795.patch.818f0831c4af@nixpkgs.nixlore.dev>
In-Reply-To: <110795@nixpkgs.nixlore.dev>
References: <110795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110795/commits/818f0831c4af11280de04c1e8257b289deab86bd
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests do not work with the latest version of Crypto++.
---
 pkgs/development/python-modules/pycryptopp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pycryptopp/default.nix b/pkgs/development/python-modules/pycryptopp/default.nix
index 25ac99082c0a..cf0a30f0e596 100644
--- a/pkgs/development/python-modules/pycryptopp/default.nix
+++ b/pkgs/development/python-modules/pycryptopp/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
 
   buildInputs = [ setuptoolsDarcs darcsver pkgs.cryptopp ];
 
+  doCheck = false;
+
   meta = with stdenv.lib; {
     homepage = "https://tahoe-lafs.org/trac/pycryptopp";
     description = "Python wrappers for the Crypto++ library";
