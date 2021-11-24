From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Revert "nixos/tests/hibernate: set memorySize to 2G"
Date: Wed, 24 Nov 2021 00:37:41 +0000
Message-ID: <147212.patch.6fd35d67295e@nixpkgs.nixlore.dev>
In-Reply-To: <147212@nixpkgs.nixlore.dev>
References: <147212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147212/commits/6fd35d67295e1000329c813c9a408eb743b137e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 471183f245c3dd85221f5821d570d4fb84c52d5a.

(cherry picked from commit a3dd4b8308d5b6a1acca2cf508c986b405c93808)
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
