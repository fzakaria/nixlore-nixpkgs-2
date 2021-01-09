From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/gitea: clean up if-else
Date: Sat, 09 Jan 2021 11:34:06 +0000
Message-ID: <108848.patch.499fd114a424@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/499fd114a4244d8c85c3d07c594b89b61945ddf2
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Henri Menke <henri@henrimenke.de>
---
 nixos/tests/gitea.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 9f269e1ca2e8..90e11fecd0b7 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -20,14 +20,7 @@ let
           enable = true;
           database = { inherit type; };
           disableRegistration = true;
-          cache = if (cache == "redis") then {
-            redis.enable = true;
-          } else if (cache == "memcache") then {
-            memcached.enable = true;
-          } else if (cache == "memory") then {
-            memory.enable = true;
-          } else {
-          };
+          cache = { ${cache}.enable = true; };
         };
         environment.systemPackages = [ pkgs.gitea pkgs.jq ];
         services.openssh.enable = true;
