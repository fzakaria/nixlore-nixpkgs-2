From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: 2026.10 -> 2026.10.1
Date: Sat, 12 Dec 2026 20:15:57 +0000
Message-ID: <601521.patch.2cc1a20dfe69@nixpkgs.nixlore.dev>
In-Reply-To: <601521@nixpkgs.nixlore.dev>
References: <601521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601521/commits/2cc1a20dfe69a47910fd3631b29aa2162fb7a16b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Halloy from 2026.10 to 2026.10.1 with the new release containing
support for X25519MLKEM768 for the first type.

Because of the PQ-TLS cipher support, I would argue that a backport is
justified, given the recent accelerated pace in terms of PQ deployment
and the fact that certain services, including my own IRC bouncer, are
now hybrid-PQ only for authentication, making this patch required for
continued use.

(cherry picked from commit 62c21a1e62dad65ce20013b19aa367dc2afcc084)
---
 pkgs/by-name/ha/halloy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index dbea6f7c9543..dc3671348030 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -7,7 +7,6 @@
   libxkbcommon,
   makeBinaryWrapper,
   nix-update-script,
-  openssl,
   sqlite,
   pkg-config,
   rustPlatform,
@@ -19,6 +18,7 @@
   libxcb,
   alsa-lib,
   zstd,
+  aws-lc,
 
   # Halloy comes with native support for a Tor proxy using Arti
   # https://halloy.chat/configuration/proxy#tor
@@ -27,16 +27,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "halloy";
-  version = "2026.10";
+  version = "2026.10.1";
 
   src = fetchFromGitHub {
     owner = "squidowl";
     repo = "halloy";
     tag = finalAttrs.version;
-    hash = "sha256-DgyS7uoLxXoH7NkcEohW9xbuWnm6VBbjIODBW3IGSUA=";
+    hash = "sha256-A+Nu/5mQtUAdPoyZVN2+9gvt9qaPC9GZ7F8/GHHocQg=";
   };
 
-  cargoHash = "sha256-S/6JHaAbT6aylj9qx40YEiMpN7Am8RFy2EpoYkbaWl4=";
+  cargoHash = "sha256-ug4NNP9DcS5mRvv19qsiwcHBYeNpJcGvr60pYklF+gU=";
 
   buildFeatures = lib.optional withTor "tor";
 
@@ -47,8 +47,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    openssl
     sqlite
+    aws-lc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
