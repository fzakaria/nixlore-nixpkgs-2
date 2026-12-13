From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuetorrent: use finalAttrs instead of rec
Date: Sun, 13 Dec 2026 23:33:38 +0000
Message-ID: <602118.patch.26cba4c8f88c@nixpkgs.nixlore.dev>
In-Reply-To: <602118@nixpkgs.nixlore.dev>
References: <602118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602118/commits/26cba4c8f88cdce978ef51d2453c00448ed3e089
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vuetorrent/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
index 8789c23f8c50..a816ba02cdac 100644
--- a/pkgs/by-name/vu/vuetorrent/package.nix
+++ b/pkgs/by-name/vu/vuetorrent/package.nix
@@ -5,18 +5,18 @@
   nix-update-script,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "vuetorrent";
-  version = "2.37.0";
+  version = "2.38.0";
 
   src = fetchFromGitHub {
     owner = "VueTorrent";
     repo = "VueTorrent";
-    tag = "v${version}";
-    hash = "sha256-Z34k5GrNF5ybhWSngWzJ8zAT/3v/wj2KmDa3FqyqmxM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KNTHLXYixJRt2GAIWj4dDD3GPnkMMXAm49kJtBT0I7E=";
   };
 
-  npmDepsHash = "sha256-kOq1ocM9OwjDTs38WjrGIpfl5o9REWyChwfBcKJZ/40=";
+  npmDepsHash = "sha256-wg+sr4e0F5vczUKPQlU2Md4smpFxtoTBSRMrDTzqkAQ=";
 
   installPhase = ''
     runHook preInstall
@@ -32,7 +32,7 @@ buildNpmPackage rec {
   meta = {
     description = "Full-featured BitTorrent client written in Vue";
     homepage = "https://github.com/VueTorrent/VueTorrent";
-    changelog = "https://github.com/VueTorrent/VueTorrent/releases/tag/${src.tag}";
+    changelog = "https://github.com/VueTorrent/VueTorrent/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
@@ -40,4 +40,4 @@ buildNpmPackage rec {
       yarn
     ];
   };
-}
+})
