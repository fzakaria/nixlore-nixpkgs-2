From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/79] nixos/tests/container-migration: fix eval
Date: Tue, 05 Oct 2021 19:46:58 +0000
Message-ID: <140669.patch.ebcdc12204b8@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/ebcdc12204b841c332c6eb75a93d7788a9e4f374
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/container-migration.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/container-migration.nix b/nixos/tests/container-migration.nix
index d23df0bab7d2..fe121c9bc98c 100644
--- a/nixos/tests/container-migration.nix
+++ b/nixos/tests/container-migration.nix
@@ -4,7 +4,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
   clientIP = "192.168.1.23";
 
   base = { lib, ... }: {
-    networking.primaryIPAddress = hostIP;
+    networking.primaryIPAddress = lib.mkForce hostIP;
 
     # Switching network stacks entirely isn't really possible. So just reboot
     # (to simulate the update, a bootloader which boots into the new config is needed).
