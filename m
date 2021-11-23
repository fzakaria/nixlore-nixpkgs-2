From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Revert "nixos/tests/hibernate: set memorySize to 2G"
Date: Tue, 23 Nov 2021 20:32:01 +0000
Message-ID: <147180.patch.a3dd4b8308d5@nixpkgs.nixlore.dev>
In-Reply-To: <147180@nixpkgs.nixlore.dev>
References: <147180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147180/commits/a3dd4b8308d5b6a1acca2cf508c986b405c93808
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 471183f245c3dd85221f5821d570d4fb84c52d5a.
---
 nixos/tests/hibernate.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index fc6857e2fd02..4f05b99a5a11 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -51,7 +51,6 @@ in makeTest {
         connect-timeout = 1
       '';
 
-      virtualisation.memorySize = 2048;
       virtualisation.diskSize = 8 * 1024;
       virtualisation.emptyDiskImages = [
         # Small root disk for installer
