From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nix-gc: default to true
Date: Mon, 26 Apr 2021 16:39:32 +0000
Message-ID: <120759.patch.d94625a0d9fa@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759/commits/d94625a0d9fa94a04bca22a6ca90e00bd6e2bb4e
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming most users want some kind of GC, turning it on makes it easy
for both newcomers and experienced users to get the behaviour they want.

Those who want it off know where to look.
---
 nixos/modules/services/misc/nix-gc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index a7a6a3b59644..2a7f8bf9fcef 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -15,7 +15,7 @@ in
     nix.gc = {
 
       automatic = mkOption {
-        default = false;
+        default = true;
         type = types.bool;
         description = "Automatically run the garbage collector at a specific time.";
       };
