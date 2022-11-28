From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] nixos/kexec-boot: reformat
Date: Mon, 28 Nov 2022 07:53:21 +0000
Message-ID: <203415.patch.ed692120e183@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/ed692120e18345ca82fec72c320f2cccb9f30cc5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches the four spaces and camel case variable naming convention
that seems the most common in separate NixOS shell script files.
---
 nixos/modules/installer/netboot/kexec-boot.sh | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 6e68e98adb3f..1b911766a3ab 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -1,10 +1,15 @@
 #!/usr/bin/env bash
-if ! kexec -v >/dev/null 2>&1; then
-  echo "kexec not found: please install kexec-tools" 2>&1
-  exit 1
+
+if ! kexec -v &>/dev/null; then
+    echo 'kexec not found: please install kexec-tools' 2>&1
+    exit 1
 fi
-SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
-kexec --load ${SCRIPT_DIR}/bzImage \
-  --initrd=${SCRIPT_DIR}/initrd.gz \
-  --command-line="$(< "${SCRIPT_DIR}/kernel-params")"
+
+kexecTree=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
+
+kexec --load \
+    --initrd="$kexecTree/initrd.gz" \
+    --command-line="$(<"$kexecTree/kernel-params")" \
+    -- "$kexecTree/bzImage"
+
 kexec -e
