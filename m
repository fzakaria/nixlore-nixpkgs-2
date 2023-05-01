From: "Mark Ruvald Pedersen" <mped@demant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virt: Don't insist on kvm support
Date: Mon, 01 May 2023 20:18:45 +0000
Message-ID: <229361.patch.6ff08ceaaf59@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361/commits/6ff08ceaaf5952ca1d22d7c38bfb9e32a1a6fe1e
X-GitHub-Login: mped-oticon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to *build* VM images without considering the build-host's
capabilities.

KVM is never a requirement; VMs runs fine without KVM - albeit slower.
This puts the onus on making KVM an opt-in capability, rather than a
necessary requirement.

Besides, QEMU is perfectly able to fallback from KVM to TCG JIT but that
can never happen if nix-daemon prevents it from ever trying.

In the current situation:
 - one *has to* modify nix.conf on Non-NixOS
 - AND have a CPU with virtualization extensions
 - AND have the {amd, intel}-kvm kernel module loaded
 - AND have correct permissions to /dev/kvm
 - and that is too much to insist on - certainly for *building* images.
---
 pkgs/build-support/vm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 403bc9b1d2da..23969250a3e7 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -322,7 +322,6 @@ rec {
      that allows you to boot into the VM and debug it interactively. */
 
   runInLinuxVM = drv: lib.overrideDerivation drv ({ memSize ? 512, QEMU_OPTS ? "", args, builder, ... }: {
-    requiredSystemFeatures = [ "kvm" ];
     builder = "${bash}/bin/sh";
     args = ["-e" (vmRunCommand qemuCommandLinux)];
     origArgs = args;
