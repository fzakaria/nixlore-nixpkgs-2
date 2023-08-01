From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-vm: stop the swtpm once qemu stops
Date: Tue, 01 Aug 2023 07:10:25 +0000
Message-ID: <246507.patch.e1d7c014dd04@nixpkgs.nixlore.dev>
In-Reply-To: <246507@nixpkgs.nixlore.dev>
References: <246507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246507/commits/e1d7c014dd04a79fe9ecd5d2af6f2a61bddeb921
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 nixos/modules/virtualisation/qemu-vm.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4ffae32dfb6e..f3539158adcf 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -204,8 +204,22 @@ let
         ${lib.getExe cfg.tpm.package} \
           socket \
           --tpmstate dir="$NIX_SWTPM_DIR" \
-          --ctrl type=unixio,path="$NIX_SWTPM_DIR"/socket \
-          "--tpm2" 1>"$NIX_SWTPM_DIR"/stdout 2>"$NIX_SWTPM_DIR"/stderr &
+          --ctrl type=unixio,path="$NIX_SWTPM_DIR"/socket,terminate \
+          --pid file="$NIX_SWTPM_DIR"/pid --daemon \
+          --tpm2 \
+          --log file="$NIX_SWTPM_DIR"/stdout,level=6
+
+        # leave a dangling subprocess
+        # because the swtpm ctrl socket has "terminate" when the last
+        # connection disconnects, it stops swtpm.
+        # When qemu stop, or if the main shell process ends, the coproc
+        # will get signaled by virtue of the pipe between main and coproc
+        # ending. Which in turns triggers a socat connect-disconnect to swtpm
+        # which will stops it.
+        coproc waitingswtpm {
+          read || :
+          echo "" | ${lib.getExe hostPkgs.socat} STDIO UNIX-CONNECT:"$NIX_SWTPM_DIR"/socket
+        }
       ''}
 
       cd "$TMPDIR"
