From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant not able to associate with home wifi using default authProtocols list
Date: Wed, 22 Dec 2021 10:11:57 +0000
Message-ID: <151729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151729
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a network config like this at home:
```nix
  networking.wireless = {
    enable = true;
    interfaces = [ "wlp3s0" ];
    networks = {
      "mySSID" = { psk = "mypassword"; };
      ...
    };
  };
```
On latest nixos, my laptop (a Lenovo x250) is completely unable to associate with the network due to authentication faults.

By leaving out the `key_mgmt` out of the wpa_supplicant config like this, i get it to work:
```
diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 07dec8ea718..0684737aef6 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -44,10 +44,12 @@ let
 
     options = [
       "ssid=${quote ssid}"
-      (if pskString != null || opts.auth != null
-        then "key_mgmt=${concatStringsSep " " opts.authProtocols}"
-        else "key_mgmt=NONE")
-    ] ++ optional opts.hidden "scan_ssid=1"
+    ] ++ optional (opts.authProtocols != null) (
+          if pskString != null || opts.auth != null
+            then"key_mgmt=${concatStringsSep " " opts.authProtocols}"
+            else "key_mgmt=NONE"
+         )
+      ++ optional opts.hidden "scan_ssid=1"
       ++ optional (pskString != null) "psk=${pskString}"
       ++ optionals (opts.auth != null) (filter (x: x != "") (splitString "\n" opts.auth))
       ++ optional (opts.priority != null) "priority=${toString opts.priority}"
@@ -253,19 +255,14 @@ in {
             };
 
             authProtocols = mkOption {
-              default = [
-                # WPA2 and WPA3
-                "WPA-PSK" "WPA-EAP" "SAE"
-                # 802.11r variants of the above
-                "FT-PSK" "FT-EAP" "FT-SAE"
-              ];
+              default = null;
               # The list can be obtained by running this command
               # awk '
               #   /^# key_mgmt: /{ run=1 }
               #   /^#$/{ run=0 }
               #   /^# [A-Z0-9-]{2,}/{ if(run){printf("\"%s\"\n", $2)} }
               # ' /run/current-system/sw/share/doc/wpa_supplicant/wpa_supplicant.conf.example
-              type = types.listOf (types.enum [
+              type = types.nullOr (types.listOf (types.enum [
                 "WPA-PSK"
                 "WPA-EAP"
                 "IEEE8021X"
@@ -287,7 +284,7 @@ in {
                 "FT-FILS-SHA384"
                 "OWE"
                 "DPP"
-              ]);
+              ]));
               description = ''
                 The list of authentication protocols accepted by this network.
                 This corresponds to the <literal>key_mgmt</literal> option in wpa_supplicant.
```
### Notify maintainers

@rnhmjoj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(tfc): `""`
 - channels(root): `"nixos-21.11.334639.9ab7d12287c, home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151729
