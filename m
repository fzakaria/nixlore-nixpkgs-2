From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos(steam): fix when gamescope isn't enabled
Date: Thu, 27 Apr 2023 18:01:31 +0000
Message-ID: <228571.patch.ca0c89900851@nixpkgs.nixlore.dev>
In-Reply-To: <228571@nixpkgs.nixlore.dev>
References: <228571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228571/commits/ca0c89900851906da9029019e2badde583c853ac
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 28985b8db17c..78001116764e 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -84,6 +84,7 @@ in {
 
     gamescopeSession = mkOption {
       description = mdDoc "Run a GameScope driven Steam session from your display-manager";
+      default = {};
       type = types.submodule {
         options = {
           enable = mkEnableOption (mdDoc "GameScope Session");
