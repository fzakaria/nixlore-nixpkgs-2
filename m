From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: Fix missing prefix in extendModules when unset in both eval- and extend-
Date: Fri, 10 Jun 2022 13:53:04 +0000
Message-ID: <177178.patch.bc7c69213cef@nixpkgs.nixlore.dev>
In-Reply-To: <177178@nixpkgs.nixlore.dev>
References: <177178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177178/commits/bc7c69213cef0ef87dc805f077b2f628a63f2c1e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9e71531a0ed03d296e56dd38f5f1864a55c64c1)
---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0bbf9d43c575..48ddb31508f2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -350,7 +350,7 @@ rec {
           evalModules (evalModulesArgs // {
             modules = regularModules ++ modules;
             specialArgs = evalModulesArgs.specialArgs or {} // specialArgs;
-            prefix = extendArgs.prefix or evalModulesArgs.prefix;
+            prefix = extendArgs.prefix or evalModulesArgs.prefix or [];
             inherit extensionOffset;
           });
 
