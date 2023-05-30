From: "Bas van Dijk" <bas@dfinity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgmanage: 11.0.1 -> 11.0.1-git-a028604
Date: Tue, 30 May 2023 04:50:51 +0000
Message-ID: <234933.patch.18b51048e742@nixpkgs.nixlore.dev>
In-Reply-To: <234933@nixpkgs.nixlore.dev>
References: <234933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234933/commits/18b51048e742a7e5f8324536094663ab75c5b1cd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last release 11.0.1 from 2018 fails the NixOS test
probably because of PostgreSQL-12 incompatibility.
Fortunately the latest master does succeed the test.

(cherry picked from commit dd2c53cb2cdc8723617f61c3134235faa1bd7cc8)
---
 pkgs/applications/misc/pgmanage/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/pgmanage/default.nix b/pkgs/applications/misc/pgmanage/default.nix
index b892ebb2a9e0..ba996181c011 100644
--- a/pkgs/applications/misc/pgmanage/default.nix
+++ b/pkgs/applications/misc/pgmanage/default.nix
@@ -1,14 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, openssl } :
-
+{ lib, stdenv, fetchFromGitHub, postgresql, openssl, nixosTests } :
+let
+  # The last release 11.0.1 from 2018 fails the NixOS test
+  # probably because of PostgreSQL-12 incompatibility.
+  # Fortunately the latest master does succeed the test.
+  rev = "a028604416be382d6d310bc68b4e7c3cd16020fb";
+in
 stdenv.mkDerivation rec {
   pname = "pgmanage";
-  version = "11.0.1";
+  version = "11.0.1-git-${builtins.substring 0 7 rev}";
 
   src = fetchFromGitHub {
     owner  = "pgManage";
     repo   = "pgManage";
-    rev    = "v${version}";
-    sha256 = "1a1dbc32b3y0ph8ydf800h6pz7dg6g1gxgid4gffk7k58xj0c5yf";
+    inherit rev;
+    sha256 = "sha256-ibCzZrqfbio1wBVFKB6S/wdRxnCc7s3IQdtI9txxhaM=";
   };
 
   patchPhase = ''
@@ -21,6 +26,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ postgresql openssl ];
 
+  passthru.tests.sign-in = nixosTests.pgmanage;
+
   meta = with lib; {
     description = "A fast replacement for PGAdmin";
     longDescription = ''
