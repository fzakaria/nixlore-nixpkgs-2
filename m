From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.headscale: fix after breaking change
Date: Mon, 08 May 2023 21:34:11 +0000
Message-ID: <230771.patch.bdd44ca9b8b0@nixpkgs.nixlore.dev>
In-Reply-To: <230771@nixpkgs.nixlore.dev>
References: <230771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230771/commits/bdd44ca9b8b0c4f4297b854a2c644e2e3e7b03ab
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/headscale.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
index 48658b5dade4..22e3df9ff0f6 100644
--- a/nixos/tests/headscale.nix
+++ b/nixos/tests/headscale.nix
@@ -10,8 +10,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
   testScript = ''
     machine.wait_for_unit("headscale")
     machine.wait_for_open_port(8080)
-    # Test basic funcionality
-    machine.succeed("headscale namespaces create test")
-    machine.succeed("headscale preauthkeys -n test create")
+    # Test basic functionality
+    machine.succeed("headscale users create test")
+    machine.succeed("headscale preauthkeys -u test create")
   '';
 })
