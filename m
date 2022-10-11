From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Use the correct option
Date: Tue, 11 Oct 2022 12:32:53 +0000
Message-ID: <195521.patch.8480a382bac5@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521/commits/8480a382bac5ad423703317e70c903de8b125923
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 37b6e6bf8cef..28b4219db126 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -6,7 +6,7 @@ let
   cfg = config.programs.steam;
 
   steam = pkgs.steam.override {
-    extraPackages = pkgs: [
+    extraPkgs = pkgs: [
       (pkgs.runCommand "share-fonts" { preferLocalBuild = true; } ''
         mkdir -p "$out/share/fonts"
         font_regexp='.*\.\(ttf\|ttc\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
