From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/headscale: update test
Date: Thu, 11 May 2023 22:32:31 +0000
Message-ID: <231371.patch.e74d936730fe@nixpkgs.nixlore.dev>
In-Reply-To: <231371@nixpkgs.nixlore.dev>
References: <231371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231371/commits/e74d936730fe6b037219976dd81923cd0760f68a
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.19.0 renamed 'namespace' to 'user'
https://github.com/juanfont/headscale/blob/main/CHANGELOG.md#0190-2023-01-29
---
 nixos/tests/headscale.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
index 48658b5dade4..d3e861c73008 100644
--- a/nixos/tests/headscale.nix
+++ b/nixos/tests/headscale.nix
@@ -12,6 +12,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     machine.wait_for_open_port(8080)
     # Test basic funcionality
     machine.succeed("headscale namespaces create test")
-    machine.succeed("headscale preauthkeys -n test create")
+    machine.succeed("headscale preauthkeys -u test create")
   '';
 })
