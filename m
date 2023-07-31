From: "dje4321" <dje4321@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kernel: Added optional support for consoleLogLevel
Date: Mon, 31 Jul 2023 11:47:54 +0000
Message-ID: <246342.patch.7f89375d2db9@nixpkgs.nixlore.dev>
In-Reply-To: <246342@nixpkgs.nixlore.dev>
References: <246342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246342/commits/7f89375d2db91069d050ad759a55587edca41176
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into an issue on my device where specifying a loglevel in the kernel parameters prevents it from entering a multi-user session properly. This change allows the loglevel parameter to be omitted from the options list.

Tested against version 23.05.git.48e82fe1b1cM (Stoat) and verified the option is removed when null is specified. Very rusty to nix so my patch may not be the most ideal. Contributions are encouraged.
---
 nixos/modules/system/boot/kernel.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 0298e28f3289..33aa52a13ad1 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -138,11 +138,13 @@ in
     };
 
     boot.consoleLogLevel = mkOption {
-      type = types.int;
+      type = types.nullOr types.int;
       default = 4;
       description = lib.mdDoc ''
-        The kernel console `loglevel`. All Kernel Messages with a log level smaller
+        The kernel console `loglevel` parameter. All Kernel Messages with a log level smaller
         than this setting will be printed to the console.
+
+        Setting a value of 'null' will omit the `loglevel` parameter
       '';
     };
 
@@ -312,7 +314,7 @@ in
         # Implement consoleLogLevel both in early boot and using sysctl
         # (so you don't need to reboot to have changes take effect).
         boot.kernelParams =
-          [ "loglevel=${toString config.boot.consoleLogLevel}" ] ++
+          optionals (config.boot.consoleLogLevel != null) [ "loglevel=${toString config.boot.consoleLogLevel}" ] ++
           optionals config.boot.vesa [ "vga=0x317" "nomodeset" ];
 
         boot.kernel.sysctl."kernel.printk" = mkDefault config.boot.consoleLogLevel;
