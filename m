From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbdplus: enable __structuredAttrs, strictDeps
Date: Sun, 13 Dec 2026 10:48:18 +0000
Message-ID: <601795.patch.fbeb14e1a991@nixpkgs.nixlore.dev>
In-Reply-To: <601795@nixpkgs.nixlore.dev>
References: <601795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601795/commits/fbeb14e1a9918257ab24194320e1d3e3692951e6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbdplus/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libbdplus/package.nix b/pkgs/by-name/li/libbdplus/package.nix
index 41b9561bd2be..4bb54a9e5087 100644
--- a/pkgs/by-name/li/libbdplus/package.nix
+++ b/pkgs/by-name/li/libbdplus/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libbdplus";
   version = "0.2.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://get.videolan.org/libbdplus/${finalAttrs.version}/libbdplus-${finalAttrs.version}.tar.bz2";
     sha256 = "sha256-uT7qPq7zPW6RVdLDSwaMUFSTqlpJNuYydPQ0KrD0Clg=";
@@ -26,7 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libgcrypt
     libgpg-error
-    gettext
+  ];
+
+  configureFlags = [
+    "LIBGCRYPT_CONFIG=${lib.getExe' (lib.getDev libgcrypt) "libgcrypt-config"}"
+    "GPG_ERROR_CONFIG=${lib.getExe' (lib.getDev libgpg-error) "gpg-error-config"}"
   ];
 
   meta = {
