From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x2goserver: fix rename whole module
Date: Fri, 11 Jun 2021 07:08:09 +0000
Message-ID: <126564.patch.3f062397a599@nixpkgs.nixlore.dev>
In-Reply-To: <126564@nixpkgs.nixlore.dev>
References: <126564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126564/commits/3f062397a5998a838fe61347b394bc199dffe96a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/x2goserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
index 6d6151f0f4be..48020fc1ceca 100644
--- a/nixos/modules/services/networking/x2goserver.nix
+++ b/nixos/modules/services/networking/x2goserver.nix
@@ -18,7 +18,7 @@ let
 
 in {
   imports = [
-    (mkAliasOptionModule [ "programs" "x2goserver" "enable" ] [ "services" "x2goserver" "enable" ])
+    (mkRenamedOptionModule [ "programs" "x2goserver" ] [ "services" "x2goserver" ])
   ];
 
   options.services.x2goserver = {
