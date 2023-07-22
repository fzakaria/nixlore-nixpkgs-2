From: "tofixrs" <tofix.rs@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atlauncher: add --no-launcher-update flag
Date: Sat, 22 Jul 2023 16:24:41 +0000
Message-ID: <244855.patch.bcbbd7deee0f@nixpkgs.nixlore.dev>
In-Reply-To: <244855@nixpkgs.nixlore.dev>
References: <244855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244855/commits/bcbbd7deee0f44a38477bb5b8ceaf41b471dd793
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the flag if there was an update the launcher wouldnt open.
---
 pkgs/games/atlauncher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
index 913b4faffb8f..afd64a26f7c3 100644
--- a/pkgs/games/atlauncher/default.nix
+++ b/pkgs/games/atlauncher/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.pname;
-      exec = finalAttrs.pname;
+      exec = "${finalAttrs.pname} --no-launcher-update true";
       icon = fetchurl {
         url = "https://avatars.githubusercontent.com/u/7068667";
         hash = "sha256-YmEkxf4rZxN3jhiib0UtdUDDcn9lw7IMbiEucBL7b9o=";
