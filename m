From: "Puck Meerburg" <puck@puckipedia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/plymouth: Use password hook
Date: Sun, 24 May 2020 16:18:59 +0000
Message-ID: <88789.patch.329b9b989699@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789/commits/329b9b989699db7820f42da177978d11eb70493a
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This loads Plymouth way earlier in the boot process, and sets it up so
password prompts are processed by Plymouth, instead of the terminal.
---
 nixos/modules/system/boot/plymouth.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 23fce22366d8..74eb2668653f 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -143,8 +143,7 @@ in
       sed -i '/loginctl/d' $out/71-seat.rules
     '';
 
-    # We use `mkAfter` to ensure that LUKS password prompt would be shown earlier than the splash screen.
-    boot.initrd.preLVMCommands = mkAfter ''
+    boot.initrd.preLogCommands = ''
       mkdir -p /etc/plymouth
       ln -s ${configFile} /etc/plymouth/plymouthd.conf
       ln -s $extraUtils/share/plymouth/plymouthd.defaults /etc/plymouth/plymouthd.defaults
@@ -154,6 +153,10 @@ in
 
       plymouthd --mode=boot --pid-file=/run/plymouth/pid --attach-to-session
       plymouth show-splash
+
+      askPassword() {
+          plymouth ask-for-password --prompt="$1"
+      }
     '';
 
     boot.initrd.postMountCommands = ''
