From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/kexec-boot: use dirname of script to resolve bzImage and initrd.gz
Date: Mon, 21 Feb 2022 16:43:22 +0000
Message-ID: <161253.patch.8ea2f75b72e1@nixpkgs.nixlore.dev>
In-Reply-To: <161253@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253/commits/8ea2f75b72e11beb34121022e4d3243bd2fb6c89
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow invoking the `kexec-boot` script without `cd`-ing into
its folder first.
---
 nixos/modules/installer/kexec/kexec-boot.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/kexec/kexec-boot.nix b/nixos/modules/installer/kexec/kexec-boot.nix
index c2f1a64a36a0..95ab774468c1 100644
--- a/nixos/modules/installer/kexec/kexec-boot.nix
+++ b/nixos/modules/installer/kexec/kexec-boot.nix
@@ -27,8 +27,9 @@
             echo "kexec not found: please install kexec-tools" 2>&1
             exit 1
           fi
-          kexec --load ./bzImage \
-            --initrd=./initrd.gz \
+          SCRIPT_DIR=$( cd -- "$( dirname -- "''${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
+          kexec --load ''${SCRIPT_DIR}/bzImage \
+            --initrd=''${SCRIPT_DIR}/initrd.gz \
             --command-line "init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}"
           kexec -e
         ''; in
