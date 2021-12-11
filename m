From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Add boot.initrd.luks.devices.<name>.waitForKeyFile
Date: Sat, 11 Dec 2021 07:14:52 +0000
Message-ID: <150196.patch.d3bb5e5b3cbe@nixpkgs.nixlore.dev>
In-Reply-To: <150196@nixpkgs.nixlore.dev>
References: <150196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150196/commits/d3bb5e5b3cbef04ce6c3aa780844de12aec08067
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index f0d3170dc5ac..e93b7a61eafa 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -206,7 +206,10 @@ let
     # LUKS
     open_normally() {
         ${if (dev.keyFile != null) then ''
-        if wait_target "key file" ${dev.keyFile}; then
+        ${optionalString dev.waitForKeyFile ''
+        wait_target "key file" ${dev.keyFile}
+        ''}
+        if [ -f "${dev.keyFile}" ]; then
             ${csopen} --key-file=${dev.keyFile} \
               ${optionalString (dev.keyFileSize != null) "--keyfile-size=${toString dev.keyFileSize}"} \
               ${optionalString (dev.keyFileOffset != null) "--keyfile-offset=${toString dev.keyFileOffset}"}
@@ -608,6 +611,16 @@ in
             '';
           };
 
+          waitForKeyFile = mkOption {
+            default = true;
+            type = types.bool;
+            description = ''
+              Whether to wait for the key file to appear. If set to false, the
+              unlocking process will immediately fail or fall back to passphrase
+              if the key file doesn't exist the first time we check.
+            '';
+          };
+
           # FIXME: get rid of this option.
           preLVM = mkOption {
             default = true;
