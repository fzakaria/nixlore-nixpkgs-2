From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.installer.*: disable documentation
Date: Sun, 15 Jan 2023 15:07:43 +0000
Message-ID: <210930.patch.a88a51565315@nixpkgs.nixlore.dev>
In-Reply-To: <210930@nixpkgs.nixlore.dev>
References: <210930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210930/commits/a88a515653153d141bf22622a1af5b7e9ae3406d
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building the manual takes a pretty long time and sufficient memory to
cause hydra failures: https://hydra.nixos.org/build/205689097#tabs-buildsteps
---
 nixos/tests/installer.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 70f5c9fa0092..4bc4a3ae807e 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -21,6 +21,8 @@ let
             <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
           ];
 
+        documentation.enable = false;
+
         # To ensure that we can rebuild the grub configuration on the nixos-rebuild
         system.extraDependencies = with pkgs; [ stdenvNoCC ];
 
