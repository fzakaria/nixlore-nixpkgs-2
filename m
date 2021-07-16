From: "Ben Price" <ben@brprice.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: print run-*-vm location with bootloader
Date: Fri, 16 Jul 2021 17:52:26 +0000
Message-ID: <130385.patch.64fdab1b0ad1@nixpkgs.nixlore.dev>
In-Reply-To: <130385@nixpkgs.nixlore.dev>
References: <130385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130385/commits/64fdab1b0ad1c1784f25731d66d7cb00392a380b
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously when doing a
  nixos-rebuild build-vm
we see a message saying how to run the VM, but with
  nixos-rebuild build-vm-with-bootloader
we did not. We now show it in both cases.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 69e0dee1d20c..697945776bf9 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -519,7 +519,7 @@ if [ "$action" = switch -o "$action" = boot -o "$action" = test -o "$action" = d
 fi
 
 
-if [ "$action" = build-vm ]; then
+if [ "$action" = build-vm -o "$action" = build-vm-with-bootloader ]; then
     cat >&2 <<EOF
 
 Done.  The virtual machine can be started by running $(echo $pathToConfig/bin/run-*-vm)
