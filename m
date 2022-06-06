From: "Leif Andersen" <leif@leifandersen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reenable ppolicy
Date: Mon, 06 Jun 2022 06:49:10 +0000
Message-ID: <176516.patch.582144e1af8e@nixpkgs.nixlore.dev>
In-Reply-To: <176516@nixpkgs.nixlore.dev>
References: <176516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176516/commits/582144e1af8e8e439e60476d1c4685583902ac1f
X-GitHub-Login: LeifAndersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was in nixos 21.11, but seems to be removed in 22.05
---
 pkgs/development/libraries/openldap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index c57aa560fc2b..2543b4359780 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation rec {
     "--enable-crypt"
     "--enable-modules"
     "--enable-overlays"
+    "--enable-ppolicy"
   ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "--with-yielding_select=yes"
     "ac_cv_func_memcmp_working=yes"
