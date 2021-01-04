From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.vault: increase memorySize to 512
Date: Mon, 04 Jan 2021 18:05:10 +0000
Message-ID: <108411.patch.1eabc4cff1bc@nixpkgs.nixlore.dev>
In-Reply-To: <108411@nixpkgs.nixlore.dev>
References: <108411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108411/commits/1eabc4cff1bc5e3d7ce536e266ddd6223352965d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
