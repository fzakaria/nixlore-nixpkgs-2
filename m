From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nixos/kexec-boot: split boot script into file
Date: Mon, 28 Nov 2022 07:53:20 +0000
Message-ID: <203415.patch.42bf624c0b57@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/42bf624c0b57ea1f8e7088ddf2dca0f9accd56ca
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/netboot/kexec-boot.sh | 10 ++++++++++
 nixos/modules/installer/netboot/netboot.nix   | 13 +------------
 2 files changed, 11 insertions(+), 12 deletions(-)
 create mode 100755 nixos/modules/installer/netboot/kexec-boot.sh

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
new file mode 100755
index 000000000000..6e68e98adb3f
--- /dev/null
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env bash
+if ! kexec -v >/dev/null 2>&1; then
+  echo "kexec not found: please install kexec-tools" 2>&1
+  exit 1
+fi
+SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
+kexec --load ${SCRIPT_DIR}/bzImage \
+  --initrd=${SCRIPT_DIR}/initrd.gz \
+  --command-line="$(< "${SCRIPT_DIR}/kernel-params")"
+kexec -e
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index e1646786755b..f5621a55895a 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -103,18 +103,7 @@ with lib;
 
     # A script invoking kexec on ./bzImage and ./initrd.gz.
     # Usually used through system.build.kexecTree, but exposed here for composability.
-    system.build.kexecScript = pkgs.writeScript "kexec-boot" ''
-      #!/usr/bin/env bash
-      if ! kexec -v >/dev/null 2>&1; then
-        echo "kexec not found: please install kexec-tools" 2>&1
-        exit 1
-      fi
-      SCRIPT_DIR=$( cd -- "$( dirname -- "''${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
-      kexec --load ''${SCRIPT_DIR}/bzImage \
-        --initrd=''${SCRIPT_DIR}/initrd.gz \
-        --command-line="$(< "''${SCRIPT_DIR}/kernel-params")"
-      kexec -e
-    '';
+    system.build.kexecScript = ./kexec-boot.sh;
 
     # A tree containing the kexec-boot script and its dependencies.
     system.build.kexecTree = pkgs.linkFarm "kexec-tree" [
