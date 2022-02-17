From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flake/nixosSystem: pass the final lib to eval-config.nix
Date: Thu, 17 Feb 2022 11:58:54 +0000
Message-ID: <160459.patch.cc815bd9762c@nixpkgs.nixlore.dev>
In-Reply-To: <160459@nixpkgs.nixlore.dev>
References: <160459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160459/commits/cc815bd9762cd5948c456c186f687f039fae1f51
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes lib extensions available in modules by default
---
 flake.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index c48d6c68e583..52a7e6a613cd 100644
--- a/flake.nix
+++ b/flake.nix
@@ -22,7 +22,7 @@
         nixos = import ./nixos/lib { lib = final; };
 
         nixosSystem = args:
-          import ./nixos/lib/eval-config.nix (args // {
+          import ./nixos/lib/eval-config.nix ({ lib = final; } // args // {
             modules = args.modules ++ [ {
               system.nixos.versionSuffix =
                 ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
