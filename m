From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python39Packages.cryptography: remove darwin from inputs
Date: Wed, 23 Mar 2022 05:46:16 +0000
Message-ID: <165381.patch.ece9e8200f3c@nixpkgs.nixlore.dev>
In-Reply-To: <165381@nixpkgs.nixlore.dev>
References: <165381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165381/commits/ece9e8200f3cb85921d8d63289389c0d7dd33ac0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/default.nix | 5 +++--
 pkgs/top-level/python-packages.nix                       | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index b63566d7dedc..b15120937f7a 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -5,7 +5,7 @@
 , setuptools-rust
 , openssl
 , cryptography_vectors
-, darwin
+, Security
 , packaging
 , six
 , isPyPy
@@ -47,7 +47,8 @@ buildPythonPackage rec {
   ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
 
   buildInputs = [ openssl ]
-             ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security libiconv ];
+    ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
+
   propagatedBuildInputs = [
     packaging
     six
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f4a3a9fba58..64d5821793ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1917,6 +1917,7 @@ in {
 
   cryptography = callPackage ../development/python-modules/cryptography {
     inherit (pkgs.darwin) libiconv;
+    inherit (pkgs.darwin.apple_sdk.frameworks) Security;
   };
 
   cryptography_vectors = callPackage ../development/python-modules/cryptography/vectors.nix { };
