From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/alps: fix for Hydra failure
Date: Fri, 25 Nov 2022 00:41:29 +0000
Message-ID: <202755.patch.1463d683a3de@nixpkgs.nixlore.dev>
In-Reply-To: <202755@nixpkgs.nixlore.dev>
References: <202755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202755/commits/1463d683a3de6ef05e086162f2d309b1706d50eb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/199758163
(cherry picked from commit d02af66091e3233af01a2d6184ca5b47f7d7e726)
---
 nixos/tests/alps.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
index 8d7814117df1..3c30be1c1887 100644
--- a/nixos/tests/alps.nix
+++ b/nixos/tests/alps.nix
@@ -90,7 +90,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     };
   };
 
-  testScript = ''
+  testScript = { nodes, ... }: ''
     server.start()
     server.wait_for_unit("postfix.service")
     server.wait_for_unit("dovecot2.service")
@@ -99,6 +99,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     client.start()
     client.wait_for_unit("alps.service")
+    client.wait_for_open_port(${toString nodes.client.config.services.alps.port})
     client.succeed("test-alps-login")
   '';
 })
