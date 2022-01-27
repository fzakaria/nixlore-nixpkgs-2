From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] flake/nixosSystem: pass the final lib to eval-config.nix
Date: Thu, 27 Jan 2022 21:08:42 +0000
Message-ID: <157056.patch.6fe8d1fed20a@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056/commits/6fe8d1fed20ae52cbfea44e590d36628ab0bdb91
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes lib extensions available in modules by default
---
 flake.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..48a43ce749de 100644
--- a/flake.nix
+++ b/flake.nix
@@ -20,7 +20,7 @@
 
         nixosSystem = args:
           import ./nixos/lib/eval-config.nix (
-            args // {
+            { lib = final; } // args // {
               modules = args.modules ++ [{
                 system.nixos.versionSuffix =
                   ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
