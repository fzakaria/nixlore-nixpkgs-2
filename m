From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] nixos/activation/bootspec: embed the entire contents of specialisation's bootspecs into the parent
Date: Mon, 09 May 2022 19:16:27 +0000
Message-ID: <172237.patch.6c0e4e892ff7@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237/commits/6c0e4e892ff70b2875da3fd04e37b7fe3019850d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/rfcs/pull/125#discussion_r871222614
---
 nixos/modules/system/activation/bootspec.nix | 38 +++++++++++---------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index c38f675cea27..f14ec65137f3 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -19,25 +19,29 @@ let
               initrd = "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}";
               initrdSecrets = "${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets";
               label = "NixOS ${config.system.nixos.codeName} ${config.system.nixos.label} (Linux ${config.boot.kernelPackages.kernel.modDirVersion})";
-
-              specialisation = lib.mapAttrs
-                (childName: childToplevel: {
-                  bootspec = "${childToplevel}/${filename}";
-                })
-                children;
             });
 
-      generator = ''
-        ${pkgs.jq}/bin/jq '
-          .toplevel = $toplevel |
-          .init = $init
-          ' \
-          --sort-keys \
-          --arg toplevel "$out" \
-          --arg init "$out/init" \
-          < ${json} \
-          > $out/${filename}
-      '';
+      generator =
+        let
+          specialisationLoader = (lib.mapAttrsToList
+            (childName: childToplevel: lib.escapeShellArgs [ "--slurpfile" childName "${childToplevel}/${filename}" ])
+            children);
+        in
+        ''
+          ${pkgs.jq}/bin/jq '
+            .toplevel = $toplevel |
+            .init = $init
+            ' \
+            --sort-keys \
+            --arg toplevel "$out" \
+            --arg init "$out/init" \
+            < ${json} \
+            | ${pkgs.jq}/bin/jq \
+              --sort-keys \
+              '.specialisation = ($ARGS.named | map_values(. | first))' \
+              ${lib.concatStringsSep " " specialisationLoader} \
+            > $out/${filename}
+        '';
     };
   };
 in
