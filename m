From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] quictls: only set `enable-ktls` flag on Linux
Date: Wed, 02 Nov 2022 16:57:15 +0000
Message-ID: <199192.patch.38217d776150@nixpkgs.nixlore.dev>
In-Reply-To: <199192@nixpkgs.nixlore.dev>
References: <199192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199192/commits/38217d77615082f601694f8e7f64c816f4990e74
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09685474e92ceb43110263f1f7fdc3be84fe46e6)
---
 pkgs/development/libraries/quictls/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
index cd0ae4d3eef4..5676f54d4f35 100644
--- a/pkgs/development/libraries/quictls/default.nix
+++ b/pkgs/development/libraries/quictls/default.nix
@@ -102,7 +102,6 @@ stdenv.mkDerivation rec {
     "shared" # "shared" builds both shared and static libraries
     "--libdir=lib"
     "--openssldir=etc/ssl"
-    "enable-ktls"
   ] ++ lib.optionals withCryptodev [
     "-DHAVE_CRYPTODEV"
     "-DUSE_CRYPTODEV_DIGESTS"
