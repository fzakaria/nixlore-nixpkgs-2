From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cacert: remove broken includeEmail option
Date: Tue, 01 Dec 2020 09:51:36 +0000
Message-ID: <105568.patch.b28436a7e9f3@nixpkgs.nixlore.dev>
In-Reply-To: <105568@nixpkgs.nixlore.dev>
References: <105568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105568/commits/b28436a7e9f38f9998e1351b9db7b22ba96ca675
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't do anything. Building with includeEmail = true produces
the same set as includeEmail = false, and the substitute rule removes
a random dictionary index operation.
---
 pkgs/data/misc/cacert/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
index 7ac6f96f66ec..b6fb01072058 100644
--- a/pkgs/data/misc/cacert/default.nix
+++ b/pkgs/data/misc/cacert/default.nix
@@ -1,6 +1,5 @@
 { stdenv, fetchurl, nss, python3
 , blacklist ? []
-, includeEmail ? false
 
 # Used for tests only
 , runCommand
@@ -42,10 +41,6 @@ stdenv.mkDerivation {
     EOF
 
     cat ${certdata2pem} > certdata2pem.py
-    ${optionalString includeEmail ''
-      # Disable CAs used for mail signing
-      substituteInPlace certdata2pem.py --replace \[\'CKA_TRUST_EMAIL_PROTECTION\'\] '''
-    ''}
   '';
 
   buildPhase = ''
