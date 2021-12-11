From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3.pkgs.cryptography: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:05 +0000
Message-ID: <150251.patch.d80c78cf097c@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/d80c78cf097cb859e3f9a642e9988cbab7e18430
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/cryptography/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index d21e6d060fe1..13ac43fbb8a5 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , rustPlatform
 , setuptools-rust
 , openssl
@@ -23,9 +23,11 @@ buildPythonPackage rec {
   pname = "cryptography";
   version = "3.4.8"; # Also update the hash in vectors.nix
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "072awar70cwfd2hnx0pvp1dkc7gw45mbm3wcyddvxz5frva5xk4l";
+  src = fetchFromGitHub {
+     owner = "pyca";
+     repo = "cryptography";
+     rev = "3.4.8";
+     sha256 = "1gv7agic13iw2hpvzqhbk46zkkw98v9iizf0ywyz6mflrylm231x";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
