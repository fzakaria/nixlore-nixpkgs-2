From: "Ming Di Leom" <43627182+curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/eternal-terminal: add bindIP option
Date: Thu, 16 Feb 2023 10:14:53 +0000
Message-ID: <216622.patch.408aa7196529@nixpkgs.nixlore.dev>
In-Reply-To: <216622@nixpkgs.nixlore.dev>
References: <216622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216622/commits/408aa719652970241257c9c98e758a4f26492ba4
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

option supported since v6.1.8
---
 nixos/modules/services/networking/eternal-terminal.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
index c6b6b04dcf72..de62f1548fa8 100644
--- a/nixos/modules/services/networking/eternal-terminal.nix
+++ b/nixos/modules/services/networking/eternal-terminal.nix
@@ -28,6 +28,14 @@ in
         '';
       };
 
+      bindIP = mkOption {
+        default = "0.0.0.0";
+        type = types.str;
+        description = lib.mdDoc ''
+          The address the server should listen on.
+        '';
+      };
+
       verbosity = mkOption {
         default = 0;
         type = types.enum (lib.range 0 9);
@@ -76,6 +84,7 @@ in
 
             [Networking]
             port = ${toString cfg.port}
+            bind_ip = ${cfg.bindIP}
 
             [Debug]
             verbose = ${toString cfg.verbosity}
