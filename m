From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.installer: bump memorySize
Date: Sun, 01 Jan 2023 12:37:56 +0000
Message-ID: <208614.patch.309ed272be60@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614/commits/309ed272be60962e4465ae7b8cd2bb5cb1bc4bee
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it the tests sometimes fail because the OOM killer is triggered.
https://hydra.nixos.org/build/204713462
---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 398ad8de19cf..300f66027899 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -291,7 +291,7 @@ let
           # builds stuff in the VM, needs more juice
           virtualisation.diskSize = 8 * 1024;
           virtualisation.cores = 8;
-          virtualisation.memorySize = 1536;
+          virtualisation.memorySize = 2047;
 
           boot.initrd.systemd.enable = systemdStage1;
 
