From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iproute2: Remove import from derivation
Date: Sun, 09 Jul 2023 09:51:35 +0000
Message-ID: <242453.patch.b320ce210c5c@nixpkgs.nixlore.dev>
In-Reply-To: <242453@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453/commits/b320ce210c5cae451db666e365bdbee5dc992e3d
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the iprout2 module used import from derivation for the
`rt_tables` configuration. By using a slim derivation and symlinks
instead, this is no longer the case.
---
 nixos/modules/config/iproute2.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/config/iproute2.nix b/nixos/modules/config/iproute2.nix
index 8f49e7dbf7de..283021e858fb 100644
--- a/nixos/modules/config/iproute2.nix
+++ b/nixos/modules/config/iproute2.nix
@@ -4,6 +4,17 @@ with lib;
 
 let
   cfg = config.networking.iproute2;
+
+  etc_iproute2 = pkgs.stdenv.mkDerivation {
+    name = "etc-iproute2";
+    src = pkgs.iproute2;
+    buildPhase = ''
+      mkdir $out
+      ln -s $src/etc/iproute2/* $out/
+      rm -f $out/rt_tables
+      cat $src/etc/iproute2/rt_tables ${builtins.toFile "rt-tables_extra-config" cfg.rttablesExtraConfig} > $out/rt_tables
+    '';
+  };
 in
 {
   options.networking.iproute2 = {
@@ -17,16 +28,5 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    environment.etc."iproute2/bpf_pinning" = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/bpf_pinning"; };
-    environment.etc."iproute2/ematch_map"  = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/ematch_map";  };
-    environment.etc."iproute2/group"       = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/group";       };
-    environment.etc."iproute2/nl_protos"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/nl_protos";   };
-    environment.etc."iproute2/rt_dsfield"  = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_dsfield";  };
-    environment.etc."iproute2/rt_protos"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_protos";   };
-    environment.etc."iproute2/rt_realms"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_realms";   };
-    environment.etc."iproute2/rt_scopes"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_scopes";   };
-    environment.etc."iproute2/rt_tables"   = { mode = "0644"; text = (fileContents "${pkgs.iproute2}/etc/iproute2/rt_tables")
-                                                                   + (optionalString (cfg.rttablesExtraConfig != "") "\n\n${cfg.rttablesExtraConfig}"); };
-  };
+  config.environment.etc = optionalAttrs cfg.enable { iproute2.source = etc_iproute2; };
 }
