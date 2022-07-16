From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/discourse: Optimize with EROFS
Date: Sat, 16 Jul 2022 17:03:46 +0000
Message-ID: <181746.patch.7ba6f74c1c0d@nixpkgs.nixlore.dev>
In-Reply-To: <181746@nixpkgs.nixlore.dev>
References: <181746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181746/commits/7ba6f74c1c0de034049456c3704e9e48fc483bda
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/discourse.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index cfac5f84a62f..35ca083c6c4e 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -30,6 +30,7 @@ import ./make-test-python.nix (
         virtualisation.memorySize = 2048;
         virtualisation.cores = 4;
         virtualisation.useNixStoreImage = true;
+        virtualisation.writableStore = false;
 
         imports = [ common/user-account.nix ];
 
