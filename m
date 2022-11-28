From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/kexec-boot: use `set -e`
Date: Mon, 28 Nov 2022 07:53:23 +0000
Message-ID: <203415.patch.6815e46397c4@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/6815e46397c44eb4300bea92d4d352e9d240a971
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's best to avoid calling `kexec` if loading the kernel fails,
in case there was another one already loaded.
---
 nixos/modules/installer/netboot/kexec-boot.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 0deec22e33f0..914aa5707331 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -1,4 +1,5 @@
 #!/usr/bin/env bash
+set -e
 
 if ! kexec -v &>/dev/null; then
     echo 'kexec not found: please install kexec-tools' 2>&1
