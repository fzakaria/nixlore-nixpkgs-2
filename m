From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-pkcs11: add fapiSupport parameter
Date: Fri, 30 Jun 2023 21:58:58 +0000
Message-ID: <240803.patch.4f34b32b8c4d@nixpkgs.nixlore.dev>
In-Reply-To: <240803@nixpkgs.nixlore.dev>
References: <240803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240803/commits/4f34b32b8c4daa823446244accd30733daa9846c
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When FAPI is not configured, tpm2-pkcs11 spits out a lot of errors. This
enables a parameter that allows to build without FAPI support.
---
 pkgs/misc/tpm2-pkcs11/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
index dd0cf011b158..d7f319576603 100644
--- a/pkgs/misc/tpm2-pkcs11/default.nix
+++ b/pkgs/misc/tpm2-pkcs11/default.nix
@@ -2,6 +2,7 @@
 , pkg-config, autoreconfHook, autoconf-archive, makeWrapper, patchelf
 , tpm2-tss, tpm2-tools, opensc, openssl, sqlite, python3, glibc, libyaml
 , abrmdSupport ? true, tpm2-abrmd ? null
+, fapiSupport ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +42,8 @@ stdenv.mkDerivation rec {
   dontStrip = true;
   dontPatchELF = true;
 
+  configureFlags = lib.optional (!fapiSupport) "--enable-fapi=no";
+
   # To be able to use the userspace resource manager, the RUNPATH must
   # explicitly include the tpm2-abrmd shared libraries.
   preFixup = let
