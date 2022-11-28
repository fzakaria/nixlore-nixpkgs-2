From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/kexec-boot: use `--append` for kernel params
Date: Mon, 28 Nov 2022 07:53:27 +0000
Message-ID: <203415.patch.7e79bde52365@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/7e79bde52365d6a3ed32488e42bbd069c74d4160
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches what the kexec reboot module does and the suggested usage
in `kexec(8)`. I believe it will behave differently, possibly for
the better, in cases where the kernel is configured with a built-in
command line to be extended.
---
 nixos/modules/installer/netboot/kexec-boot.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 580e637f1026..946741ceabc9 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -16,7 +16,7 @@ kexecTree=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
 kexec --load \
     --kexec-syscall-auto \
     --initrd="$kexecTree/initrd" \
-    --command-line="$(<"$kexecTree/kernel-params")" \
+    --append="$(<"$kexecTree/kernel-params")" \
     -- "$kexecTree/kernel"
 
 if [[ -d /run/systemd/system ]] && command -v systemctl >/dev/null; then
