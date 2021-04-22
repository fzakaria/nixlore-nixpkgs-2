From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.vault: increase memorySize to 512
Date: Thu, 22 Apr 2021 06:58:03 +0000
Message-ID: <120157.patch.84098bc4105a@nixpkgs.nixlore.dev>
In-Reply-To: <120157@nixpkgs.nixlore.dev>
References: <120157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120157/commits/84098bc4105a6339bb61cd3a8085408f448d4e37
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1eabc4cff1bc5e3d7ce536e266ddd6223352965d)
---
 nixos/tests/vault.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/vault.nix b/nixos/tests/vault.nix
index ac8cf0703da5..20cc8f4c6922 100644
--- a/nixos/tests/vault.nix
+++ b/nixos/tests/vault.nix
@@ -8,6 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
     environment.systemPackages = [ pkgs.vault ];
     environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
     services.vault.enable = true;
+    virtualisation.memorySize = 512;
   };
 
   testScript =
