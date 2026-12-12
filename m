From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-tui: 3.0.0 -> 3.0.3
Date: Sat, 12 Dec 2026 23:18:52 +0000
Message-ID: <601588.patch.2866044c2d50@nixpkgs.nixlore.dev>
In-Reply-To: <601588@nixpkgs.nixlore.dev>
References: <601588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601588/commits/2866044c2d50c1ac91b140381b2fca3969ecba26
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/tw/twitch-tui/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
index 7d8ddbf66896..5dd0acd2f458 100644
--- a/pkgs/by-name/tw/twitch-tui/package.nix
+++ b/pkgs/by-name/tw/twitch-tui/package.nix
@@ -1,24 +1,25 @@
 {
   lib,
   fetchFromGitHub,
-  rustPlatform,
+  rustPackages_1_100,
   nix-update-script,
   pkg-config,
   openssl,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+# Requires Rust 1.100, switch back to rustPlatform when it is the default
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "twitch-tui";
-  version = "3.0.0";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "Xithrius";
     repo = "twitch-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xPCv+69e9JIPl7K59r8PfGeuqqJcwO4ZXXHNuWMc/FA=";
+    hash = "sha256-+wejhvBvuBwaxnOqy6Bk9E37L894UmoHHnUBplg74AQ=";
   };
 
-  cargoHash = "sha256-kUAv0+BpC3l2Z8Tos/X7bysrjoqXODBPdJ9fz6Wocx4=";
+  cargoHash = "sha256-xVcySDXVdXSffysVJr5e+7bm3uaeWM/rKYRQSF+eg2g=";
 
   nativeBuildInputs = [
     pkg-config
