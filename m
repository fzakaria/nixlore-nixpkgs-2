From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/modules: pass specialArgs as a module argument
Date: Thu, 06 May 2021 01:49:00 +0000
Message-ID: <121870.patch.c949e6022078@nixpkgs.nixlore.dev>
In-Reply-To: <121870@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870/commits/c949e6022078188e2fbcf0d9306c4d9cf018876e
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d515ee24d16e..cc38e4cba87a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -127,7 +127,7 @@ rec {
         let collected = collectModules
           (specialArgs.modulesPath or "")
           (modules ++ [ internalModule ])
-          ({ inherit lib options config; } // specialArgs);
+          ({ inherit lib options config specialArgs; } // specialArgs);
         in mergeModules prefix (reverseList collected);
 
       options = merged.matchedOptions;
