From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gale: reenable skipped check
Date: Fri, 27 Nov 2026 18:47:29 +0000
Message-ID: <594305.patch.69fae7fdadb2@nixpkgs.nixlore.dev>
In-Reply-To: <594305@nixpkgs.nixlore.dev>
References: <594305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594305/commits/69fae7fdadb23374270ff4ef6f72f582261dcc98
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 74e53b13a978..9d5c905ac352 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -76,10 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-wSXCed5CK+GxxDIXmWcSwwFJesAKVJ550CNADkdjWcg=";
 
-  checkFlags = [
-    "--skip=config::bepinex::tests::check_from_string" # Fails a left == right check, even with left and right data being identical
-  ];
-
   nativeBuildInputs = [
     jq
     moreutils
