From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.libargon2: fix build
Date: Wed, 21 Jun 2023 19:06:56 +0000
Message-ID: <239036.patch.d6660fa81bb6@nixpkgs.nixlore.dev>
In-Reply-To: <239036@nixpkgs.nixlore.dev>
References: <239036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239036/commits/d6660fa81bb6c14c2b6565ccada1b459ae25d9df
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, LIBRARIES includes both $(LIB_SH) (the shared library),
and $(LIB_ST) (the static library).
---
 pkgs/development/libraries/libargon2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
index 4eb28fb02fe2..ae9ba47cdc3f 100644
--- a/pkgs/development/libraries/libargon2/default.nix
+++ b/pkgs/development/libraries/libargon2/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
     "ARGON2_VERSION=${version}"
     "LIBRARY_REL=lib"
     "PKGCONFIG_REL=lib"
+  ] ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "LIBRARIES=$(LIB_ST)"
   ];
 
   meta = with lib; {
