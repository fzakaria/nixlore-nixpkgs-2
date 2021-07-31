From: =?utf-8?q?Stanis=C5=82aw_Drozd?= <drozdziak1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/networking/mjpg-streamer.nix
Date: Sat, 31 Jul 2021 14:38:52 +0000
Message-ID: <132224.patch.a145ecdb552a@nixpkgs.nixlore.dev>
In-Reply-To: <132224@nixpkgs.nixlore.dev>
References: <132224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132224/commits/a145ecdb552ae554cc881bdd30a01901aabad8c6
X-GitHub-Login: drozdziak1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/modules/services/networking/mjpg-streamer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mjpg-streamer.nix b/nixos/modules/services/networking/mjpg-streamer.nix
index c9b2cec313e7..07a7643cb0c2 100644
--- a/nixos/modules/services/networking/mjpg-streamer.nix
+++ b/nixos/modules/services/networking/mjpg-streamer.nix
@@ -70,7 +70,7 @@ in
       };
 
       script = let
-        inputPlugins = foldr (input: acc: "-i \"" + input + "\" " + acc) "" cfg.inputPlugins;
+        inputPlugins = foldr (input: acc: ''-i "${input}" ${acc}'') "" cfg.inputPlugins;
       in
         ''
           OPLUGIN='${cfg.outputPlugin}'
