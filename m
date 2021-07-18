From: "Michael Fellinger" <michael.fellinger@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-pkcs11: 1.5.0 -> 1.6.0
Date: Sun, 18 Jul 2021 16:59:49 +0000
Message-ID: <130568.patch.cc2ed4b0e04a@nixpkgs.nixlore.dev>
In-Reply-To: <130568@nixpkgs.nixlore.dev>
References: <130568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130568/commits/cc2ed4b0e04a96160805d0e2ada81d91cb4b63c3
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tpm2-pkcs11/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
index 232b86b1e7ab..0eb7b8f80160 100644
--- a/pkgs/misc/tpm2-pkcs11/default.nix
+++ b/pkgs/misc/tpm2-pkcs11/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, substituteAll
+{ stdenv, lib, fetchFromGitHub, substituteAll, nix-update-script
 , pkg-config, autoreconfHook, autoconf-archive, makeWrapper, patchelf
 , tpm2-tss, tpm2-tools, opensc, openssl, sqlite, python37, glibc, libyaml
 , abrmdSupport ? true, tpm2-abrmd ? null
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tpm2-pkcs11";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
     repo = pname;
     rev = version;
-    sha256 = "0sm73a762c7qd6x3f052m00d7daprifimsfa17dfdf4jvy9fqy56";
+    sha256 = "sha256-UA0V2jwDDk60iwr+M//4gX1RQeXu1jhMV7PpxM0wfqQ=";
   };
 
   patches = lib.singleton (
@@ -69,6 +69,8 @@ stdenv.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath [ tpm2-tools ]}
   '';
 
+  passthru.updateScript = nix-update-script { attrPath = pname; };
+
   meta = with lib; {
     description = "A PKCS#11 interface for TPM2 hardware";
     homepage = "https://github.com/tpm2-software/tpm2-pkcs11";
