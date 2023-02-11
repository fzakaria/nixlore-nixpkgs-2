From: "Rafal Proszowski" <paroxp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/prowlarr: add package and datadir options
Date: Sat, 11 Feb 2023 12:27:11 +0000
Message-ID: <215817.patch.cfc0550cee59@nixpkgs.nixlore.dev>
In-Reply-To: <215817@nixpkgs.nixlore.dev>
References: <215817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817/commits/cfc0550cee59ba58962e8fd99e795681fe675e32
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should bring Prowlarr a little closer to sonarr and radarr in terms
of alignment. Mainly, allows choosing a different source for the package
than the stable branch.

The default value for `dataDir` destination changes.

Users might want to set their old destination path in the config, or
manually move the files:

```
mkdir /tmp/Prowlarr
mv -r /var/lib/prowlarr/* /tmp/Prowlarr
mkdir -p /var/lib/prowlarr/.config
mv -r /tmp/Prowlarr /var/lib/prowlarr/.config
```
---
 nixos/modules/services/misc/prowlarr.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index 77b8ec989479..15e5477cc36d 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -11,11 +11,26 @@ in
     services.prowlarr = {
       enable = mkEnableOption (lib.mdDoc "Prowlarr");
 
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/prowlarr/.config/Prowlarr";
+        description = lib.mdDoc "The directory where Prowlarr stores its data files.";
+      };
+
       openFirewall = mkOption {
         type = types.bool;
         default = false;
         description = lib.mdDoc "Open ports in the firewall for the Prowlarr web interface.";
       };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.prowlarr;
+        defaultText = literalExpression "pkgs.prowlarr";
+        description = lib.mdDoc ''
+          Prowlarr package to use.
+        '';
+      };
     };
   };
 
@@ -29,7 +44,7 @@ in
         Type = "simple";
         DynamicUser = true;
         StateDirectory = "prowlarr";
-        ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";
+        ExecStart = "${cfg.package}/bin/Prowlarr -nobrowser -data=${cfg.dataDir}";
         Restart = "on-failure";
       };
     };
