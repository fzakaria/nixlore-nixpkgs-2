From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.installer.*: increase RAM for the VM
Date: Sun, 15 Jan 2023 14:10:06 +0000
Message-ID: <210919.patch.ad78ce37fac8@nixpkgs.nixlore.dev>
In-Reply-To: <210919@nixpkgs.nixlore.dev>
References: <210919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210919/commits/ad78ce37fac86713196d4031534904a60ac297e7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They started to fail too often; in particular the .swraid test:
https://hydra.nixos.org/build/205689097#tabs-buildsteps
---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 70f5c9fa0092..f8a5095c9615 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -307,7 +307,7 @@ let
           # builds stuff in the VM, needs more juice
           virtualisation.diskSize = 8 * 1024;
           virtualisation.cores = 8;
-          virtualisation.memorySize = 1536;
+          virtualisation.memorySize = 1792;
 
           boot.initrd.systemd.enable = systemdStage1;
 
