From: "Hans Christian Schmitz" <git@hcsch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-resolved: add mdns support option
Date: Tue, 17 Jan 2023 01:29:08 +0000
Message-ID: <211169.patch.c99bf5e68c35@nixpkgs.nixlore.dev>
In-Reply-To: <211169@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169/commits/c99bf5e68c355d6e21c46d77f063ca9d459152e6
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd gained configuration support for mdns with version 234
https://github.com/systemd/systemd/blob/841dfd3dc0dd370a21f190a5b7b870db1c95f7e6/NEWS#L7834-L7836
---
 nixos/modules/system/boot/resolved.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 0ab2a875975d..0c88ec4e3226 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -48,6 +48,20 @@ in
       '';
     };
 
+    services.resolved.mdns = mkOption {
+      default = "true";
+      example = "false";
+      type = types.enum [ "true" "resolve" "false" ];
+      description = lib.mdDoc ''
+        Controls Multicast DNS support (RFC 6762[2]) on the local host.
+
+        If set to
+        - `"true"`: Enables full Multicast DNS responder and resolver support.
+        - `"false"`: Disables both.
+        - `"resolve"`: Only resolution support is enabled, but responding is disabled.
+      '';
+    };
+
     services.resolved.llmnr = mkOption {
       default = "true";
       example = "false";
@@ -130,6 +144,7 @@ in
           "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
         ${optionalString (cfg.domains != [])
           "Domains=${concatStringsSep " " cfg.domains}"}
+        MulticastDNS=${cfg.mdns}
         LLMNR=${cfg.llmnr}
         DNSSEC=${cfg.dnssec}
         ${config.services.resolved.extraConfig}
