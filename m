From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.vault: increase memorySize to 512
Date: Mon, 21 Dec 2020 13:21:30 +0000
Message-ID: <107323.patch.62dfa46b6be4@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323/commits/62dfa46b6be4c8cead03f590c2b011c6f6ba94d0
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
