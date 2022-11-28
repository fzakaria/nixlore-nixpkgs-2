From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nixos/kexec{,-boot}: use `--kexec-syscall-auto`
Date: Mon, 28 Nov 2022 07:53:26 +0000
Message-ID: <203415.patch.ae3e3d97a953@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/ae3e3d97a953602bb2e5e922e17bac1cd3eb19cf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is substantially faster, at least on my AArch64 test system;
the initial load of the netboot initrd takes almost half the time,
but more importantly the kernel boots in about 10 seconds rather
than 6 minutes. It's also required in certain configurations, per
`kexec(8)`, and shouldn't hurt on others:

    -a (--kexec-syscall-auto)
           Try the new KEXEC_FILE_LOAD syscall first and  when  it  is  not
           supported  or  the kernel does not understand the supplied image
           fall back to the old KEXEC_LOAD interface.

           There is no one single interface that always works.

           KEXEC_FILE_LOAD is required on systems that use locked-down  se‐
           cure  boot  to  verify  the kernel signature.  KEXEC_LOAD may be
           also disabled in the kernel configuration.

           KEXEC_LOAD is required for some kernel image formats and on  ar‐
           chitectures that do not implement KEXEC_FILE_LOAD.

The only downsides I can see are that this option has only been
supported since kexec-tools 2.0.17 (April 2018), and the system call
was limited to loading a 2 GiB initramfs before Linux 6.0 (now 4 GiB;
both limits considerably larger than the netboot initramfs, which is
already pretty huge.)
---
 nixos/modules/installer/netboot/kexec-boot.sh | 1 +
 nixos/modules/system/boot/kexec.nix           | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 4bc8b3782329..580e637f1026 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -14,6 +14,7 @@ fi
 kexecTree=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
 
 kexec --load \
+    --kexec-syscall-auto \
     --initrd="$kexecTree/initrd" \
     --command-line="$(<"$kexecTree/kernel-params")" \
     -- "$kexecTree/kernel"
diff --git a/nixos/modules/system/boot/kexec.nix b/nixos/modules/system/boot/kexec.nix
index 02c2713ede11..4323ed7f2df3 100644
--- a/nixos/modules/system/boot/kexec.nix
+++ b/nixos/modules/system/boot/kexec.nix
@@ -25,7 +25,11 @@
               exit 1
             fi
             echo "Loading NixOS system via kexec."
-            exec kexec --load $p/kernel --initrd=$p/initrd --append="$(cat $p/kernel-params) init=$p/init"
+            exec kexec --load \
+              --kexec-syscall-auto \
+              --initrd="$p/initrd" \
+              --append="$(<"$p/kernel-params") init=$p/init" \
+              -- "$p/kernel"
           '';
       };
   };
