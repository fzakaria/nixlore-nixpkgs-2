From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.isso: fix failing test
Date: Thu, 04 Aug 2022 21:13:23 +0000
Message-ID: <185156.patch.1339f1e02b23@nixpkgs.nixlore.dev>
In-Reply-To: <185156@nixpkgs.nixlore.dev>
References: <185156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185156/commits/1339f1e02b23023aa29a12d1f817feab95cfc3c7
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failed because the python variable port wasn't defined. We
insert the nix variable port with string interpolation instead.
---
 nixos/tests/isso.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/isso.nix b/nixos/tests/isso.nix
index f4560ba3e635..575e1c52eccf 100644
--- a/nixos/tests/isso.nix
+++ b/nixos/tests/isso.nix
@@ -22,7 +22,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   ''
     machine.wait_for_unit("isso.service")
 
-    machine.wait_for_open_port(port)
+    machine.wait_for_open_port(${toString port})
 
     machine.succeed("curl --fail http://localhost:${toString port}/?uri")
     machine.succeed("curl --fail http://localhost:${toString port}/js/embed.min.js")
