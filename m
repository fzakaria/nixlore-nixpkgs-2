From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wpa_supplicant: support spaces in config file name
Date: Sat, 01 Aug 2020 20:16:25 +0000
Message-ID: <94473.patch.c258bfbf5e50@nixpkgs.nixlore.dev>
In-Reply-To: <94473@nixpkgs.nixlore.dev>
References: <94473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94473/commits/c258bfbf5e5036d988a4c691ec71a3685a5aae92
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wpa_supplicant.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index a4a8a13abe68..815eed35c3bc 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -243,22 +243,22 @@ in {
       path = [ pkgs.wpa_supplicant ];
 
       script = ''
-        iface_args="-s -u -D${cfg.driver} -c ${cfg.configFile}"
+        iface_args=(-s -u -D${escapeShellArg cfg.driver} -c ${escapeShellArg cfg.configFile})
         ${if ifaces == [] then ''
           for i in $(cd /sys/class/net && echo *); do
             DEVTYPE=
-            UEVENT_PATH=/sys/class/net/$i/uevent
+            UEVENT_PATH="/sys/class/net/$i/uevent"
             if [ -e "$UEVENT_PATH" ]; then
               source "$UEVENT_PATH"
-              if [ "$DEVTYPE" = "wlan" -o -e /sys/class/net/$i/wireless ]; then
-                args+="''${args:+ -N} -i$i $iface_args"
+              if [ "$DEVTYPE" = wlan -o -e "/sys/class/net/$i/wireless" ]; then
+                args+=(''${args:+-N} -i"$i" "''${iface_args[@]}")
               fi
             fi
           done
         '' else ''
-          args="${concatMapStringsSep " -N " (i: "-i${i} $iface_args") ifaces}"
+          args=(${concatMapStringsSep " -N " (i: ''-i${escapeShellArg i} "''${iface_args[@]}"'') ifaces})
         ''}
-        exec wpa_supplicant $args
+        exec wpa_supplicant "''${args[@]}"
       '';
     };
 
