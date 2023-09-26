From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: drop manual -lgcc_s flag
Date: Tue, 26 Sep 2023 10:20:18 +0000
Message-ID: <257420.patch.d6bdc338e684@nixpkgs.nixlore.dev>
In-Reply-To: <257420@nixpkgs.nixlore.dev>
References: <257420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257420/commits/d6bdc338e68469412ea39c29e9168d76e73695c0
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in 397f5c37df025e561b0cc94e71077fa0a06679f6 — it seems to have a negative effect those days
at configuration time.

It does not affect static builds.
---
 pkgs/os-specific/linux/cryptsetup/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
index fbff9a3363de..9db4503de3e4 100644
--- a/pkgs/os-specific/linux/cryptsetup/default.nix
+++ b/pkgs/os-specific/linux/cryptsetup/default.nix
@@ -38,8 +38,6 @@ stdenv.mkDerivation rec {
     substituteInPlace tests/unit-utils-io.c --replace "| O_DIRECT" ""
   '';
 
-  NIX_LDFLAGS = lib.optionalString (stdenv.cc.isGNU && !stdenv.hostPlatform.isStatic) "-lgcc_s";
-
   configureFlags = [
     "--with-crypto_backend=openssl"
     "--disable-ssh-token"
