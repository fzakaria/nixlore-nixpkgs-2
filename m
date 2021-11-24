From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Revert "nixosTests.installer: increase the VM memory"
Date: Wed, 24 Nov 2021 00:37:45 +0000
Message-ID: <147212.patch.6d94c4ae5c09@nixpkgs.nixlore.dev>
In-Reply-To: <147212@nixpkgs.nixlore.dev>
References: <147212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147212/commits/6d94c4ae5c09c617afa4cb9b560277200c0f00d0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 60c52309689d7a9260035b66e7a7f29f2b92880e.

(cherry picked from commit 34daee8a950837e097d8751716854a4442e5cc88)
---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 1ff3dc76f4b6..513d2506e941 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -288,7 +288,7 @@ let
           # builds stuff in the VM, needs more juice
           virtualisation.diskSize = 8 * 1024;
           virtualisation.cores = 8;
-          virtualisation.memorySize = 2048;
+          virtualisation.memorySize = 1536;
 
           # Use a small /dev/vdb as the root disk for the
           # installer. This ensures the target disk (/dev/vda) is
