From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.installer: bump memorySize
Date: Sun, 15 Jan 2023 21:24:15 +0000
Message-ID: <210987.patch.0dec3c6e7ee5@nixpkgs.nixlore.dev>
In-Reply-To: <210987@nixpkgs.nixlore.dev>
References: <210987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210987/commits/0dec3c6e7ee51847794b4cc18bdff52a448bcbae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it the tests sometimes fail because the OOM killer is triggered.
https://hydra.nixos.org/build/204713462

(cherry picked from commit 309ed272be60962e4465ae7b8cd2bb5cb1bc4bee)
---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 9b3c8a762991..b80b7e3081fe 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -291,7 +291,7 @@ let
           # builds stuff in the VM, needs more juice
           virtualisation.diskSize = 8 * 1024;
           virtualisation.cores = 8;
-          virtualisation.memorySize = 1536;
+          virtualisation.memorySize = 2047;
 
           boot.initrd.systemd.enable = systemdStage1;
 
