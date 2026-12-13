From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artalk: 2.10.1 -> 2.10.1-unstable-2026-12-07
Date: Sun, 13 Dec 2026 18:18:01 +0000
Message-ID: <601957.patch.14e90fe0e5a0@nixpkgs.nixlore.dev>
In-Reply-To: <601957@nixpkgs.nixlore.dev>
References: <601957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601957/commits/14e90fe0e5a0ada52e9508bb25f2e984da3c66ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89bcb6d9d3ad21082aaa50be21a554322aab6d93)
---
 pkgs/by-name/ar/artalk/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index 0b8fb704910f..7489ec96e4b1 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -13,21 +13,23 @@
 
 buildGoModule (finalAttrs: {
   pname = "artalk";
-  version = "2.10.1";
+  version = "2.10.1-unstable-2026-12-07";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ArtalkJS";
     repo = "artalk";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4usppJGMfKRChSfDcXgouXtHiwaO+xNwyt9aIvpRjN4=";
+    rev = "4608ed520ac7f21058b877f27e6fa8e23c094269";
+    hash = "sha256-xRUmpcGPAMsb+0UpVB//hDOCpcq1IQnrhyX0VvKER4A=";
   };
 
-  vendorHash = "sha256-xSIkJKlWGbdBlez7jPaoeHuYbyO+2237sZ/yxjUcHf8=";
+  vendorHash = "sha256-OMTCC+gADYwyvpGnzq24X2TG2TtdByXL8tPCFTYmUzU=";
 
   ldflags = [
     "-s"
+    "-X github.com/artalkjs/artalk/v2/internal/config.Version=v${finalAttrs.version}"
+    "-X github.com/artalkjs/artalk/v2/internal/config.buildCommitHash=${finalAttrs.src.rev}"
   ];
 
   preConfigure = ''
@@ -68,7 +70,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Self-hosted comment system";
     homepage = "https://github.com/ArtalkJS/Artalk";
-    changelog = "https://github.com/ArtalkJS/Artalk/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ArtalkJS/Artalk/compare/v2.10.1...${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "artalk";
