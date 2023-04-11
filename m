From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix small syntax error
Date: Tue, 11 Apr 2023 22:57:26 +0000
Message-ID: <225819.patch.ad6fc129406c@nixpkgs.nixlore.dev>
In-Reply-To: <225819@nixpkgs.nixlore.dev>
References: <225819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225819/commits/ad6fc129406c59988489e36c7f1ac142c094bedf
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: leoluk <859697+leoluk@users.noreply.github.com>
---
 nixos/modules/hardware/memreserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/memreserver.nix b/nixos/modules/hardware/memreserver.nix
index f7df47f149f7..2a94ac160f57 100644
--- a/nixos/modules/hardware/memreserver.nix
+++ b/nixos/modules/hardware/memreserver.nix
@@ -15,7 +15,7 @@ with lib;
     };
   };
 
-  config = mkIf hardware.memreserver.enable {
+  config = mkIf config.hardware.memreserver.enable {
     systemd.services.memreserver = {
       description = "Sleep hook which frees up RAM needed to evacuate GPU VRAM into";
       before = [ "sleep.target" ];
