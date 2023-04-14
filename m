From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lorri: install direnv
Date: Fri, 14 Apr 2023 13:19:46 +0000
Message-ID: <226150.patch.1c5ca89f42e6@nixpkgs.nixlore.dev>
In-Reply-To: <226150@nixpkgs.nixlore.dev>
References: <226150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226150/commits/1c5ca89f42e6cc17815f8e10585c8f862172158e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

direnv is required to allow files to be run by lorri, so it should be installed, too.
---
 nixos/modules/services/development/lorri.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
index 8c64e3d9a560..74f56f5890fc 100644
--- a/nixos/modules/services/development/lorri.nix
+++ b/nixos/modules/services/development/lorri.nix
@@ -50,6 +50,6 @@ in {
       };
     };
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package pkgs.direnv ];
   };
 }
