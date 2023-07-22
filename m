From: "tofixrs" <tofix.rs@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atlauncher: add --no-launcher-update true
Date: Sat, 22 Jul 2023 15:37:57 +0000
Message-ID: <244850.patch.f3e60a065eb2@nixpkgs.nixlore.dev>
In-Reply-To: <244850@nixpkgs.nixlore.dev>
References: <244850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244850/commits/f3e60a065eb2e90a02e0a5ca7b1a56da71a7d317
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher doesnt open without the flag if theres an update. Probably
caused by it not being able to acess the nix store.
---
 pkgs/games/atlauncher/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
index d7ef97657ecd..a1f5fae5bcc3 100644
--- a/pkgs/games/atlauncher/default.nix
+++ b/pkgs/games/atlauncher/default.nix
@@ -36,7 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.pname;
-      exec = finalAttrs.pname;
+      # --no-launcher-update due to the launcher not opening if theres an update
+      exec = "${finalAttrs.pname} --no-launcher-update true";
       icon = fetchurl {
         url = "https://avatars.githubusercontent.com/u/7068667";
         hash = "sha256-YmEkxf4rZxN3jhiib0UtdUDDcn9lw7IMbiEucBL7b9o=";
