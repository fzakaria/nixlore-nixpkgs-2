From: "Tris Emmy Wilson" <tris@tris.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucommon: use GnuTLS version for top-level alias
Date: Sun, 23 Jan 2022 21:08:44 +0000
Message-ID: <156366.patch.b1d0fe85e9dd@nixpkgs.nixlore.dev>
In-Reply-To: <156366@nixpkgs.nixlore.dev>
References: <156366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156366/commits/b1d0fe85e9dd4e265eb8baf6bdd0cc3673fd4019
X-GitHub-Login: an-empty-string
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucommon 7.0.0 does not build with OpenSSL 1.1, instead requiring 1.0.2 which is
no longer supported (and marked insecure in nixpkgs). It does build with GnuTLS,
so use that instead.

This change also allows the `twinkle` package to build without enabling insecure
packages.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a775c0655d97..485e98d5a3d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20204,14 +20204,14 @@ with pkgs;
 
   utmps = skawarePackages.utmps;
 
-  ucommon = ucommon_openssl;
+  ucommon = ucommon_gnutls;
 
   ucommon_openssl = callPackage ../development/libraries/ucommon {
     gnutls = null;
     openssl = openssl_1_0_2;
   };
 
-  ucommon_gnutls = lowPrio (ucommon.override {
+  ucommon_gnutls = lowPrio (ucommon_openssl.override {
     openssl = null;
     zlib = null;
     gnutls = gnutls;
