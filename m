From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.libargon2: fix build
Date: Fri, 23 Jun 2023 11:59:12 +0000
Message-ID: <239353.patch.dada6827d891@nixpkgs.nixlore.dev>
In-Reply-To: <239353@nixpkgs.nixlore.dev>
References: <239353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239353/commits/dada6827d8913c6d5838fe7f28ff2c2a873ea745
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, LIBRARIES includes both $(LIB_SH) (the shared library),
and $(LIB_ST) (the static library).

(cherry picked from commit d6660fa81bb6c14c2b6565ccada1b459ae25d9df)
---
 pkgs/development/libraries/libargon2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
index 19ca4fab4013..f111954828b2 100644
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
