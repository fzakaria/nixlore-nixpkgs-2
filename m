From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: use native qemu when cross-compiling
Date: Tue, 21 Sep 2021 02:19:50 +0000
Message-ID: <138774.patch.e80cd6044258@nixpkgs.nixlore.dev>
In-Reply-To: <138774@nixpkgs.nixlore.dev>
References: <138774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138774/commits/e80cd6044258f90b1d1cf2f3df567d67a88e0c4a
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a more sensible default for the qemu package.
If you're cross-compiling a NixOS VM, you're more likely to want
to run the VM on the build machine than the host machine.
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index edc6dfdc15ae..5a615f4899a5 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -594,7 +594,7 @@ in
       package =
         mkOption {
           type = types.package;
-          default = cfg.host.pkgs.qemu_kvm;
+          default = cfg.host.pkgs.pkgsBuildBuild.qemu_kvm;
           example = "pkgs.qemu_test";
           description = lib.mdDoc "QEMU package to use.";
         };
