From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nixos/kexec-boot: improve error reporting
Date: Mon, 28 Nov 2022 07:53:24 +0000
Message-ID: <203415.patch.be0d51a1dd59@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/be0d51a1dd593a71c0ea30cd25d31cfb140d7eca
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix stderr redirection, add a check for running the script as a normal
user, and switch from echo to printf based on my general bias.
---
 nixos/modules/installer/netboot/kexec-boot.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 914aa5707331..13e90a2d6c63 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -1,8 +1,13 @@
 #!/usr/bin/env bash
 set -e
 
-if ! kexec -v &>/dev/null; then
-    echo 'kexec not found: please install kexec-tools' 2>&1
+if ! kexec --version &>/dev/null; then
+    printf >&2 'kexec not found: please install kexec-tools\n'
+    exit 1
+fi
+
+if (( EUID != 0 )); then
+    printf >&2 'kexec-boot must be run as root\n'
     exit 1
 fi
 
