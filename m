From: "Shiva Kaul" <shiva.kaul@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spiped: remove broken chmod's from preStart
Date: Fri, 06 Jan 2023 20:19:50 +0000
Message-ID: <209368.patch.7734ba138e5f@nixpkgs.nixlore.dev>
In-Reply-To: <209368@nixpkgs.nixlore.dev>
References: <209368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209368/commits/7734ba138e5fe22384299732aab74217dbe63dac
X-GitHub-Login: shivak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `chmod`s which were (1) broken and (2) no longer considered good Nix practice.
---
 nixos/modules/services/networking/spiped.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/spiped.nix b/nixos/modules/services/networking/spiped.nix
index 3e01ace54ad1..81df3044e3f4 100644
--- a/nixos/modules/services/networking/spiped.nix
+++ b/nixos/modules/services/networking/spiped.nix
@@ -64,9 +64,10 @@ in
                 description = lib.mdDoc ''
                   Name of a file containing the spiped key. As the
                   daemon runs as the `spiped` user, the
-                  key file must be somewhere owned by that user. By
-                  default, we recommend putting the keys for any spipe
-                  services in `/var/lib/spiped`.
+                  key file must be somewhere owned by that user. To
+                  securely manage within your configuration, rather
+                  than referencing static files, consider a tool such
+                  as agenix or sops-nix.
                 '';
               };
 
@@ -188,18 +189,10 @@ in
         PermissionsStartOnly = true;
       };
 
-      preStart  = ''
-        cd /var/lib/spiped
-        chmod -R 0660 *
-        chown -R spiped:spiped *
-      '';
       scriptArgs = "%i";
       script = "exec ${pkgs.spiped}/bin/spiped -F `cat /etc/spiped/$1.spec`";
     };
 
-    system.activationScripts.spiped = optionalString (cfg.config != {})
-      "mkdir -p /var/lib/spiped";
-
     # Setup spiped config files
     environment.etc = mapAttrs' (name: cfg: nameValuePair "spiped/${name}.spec"
       { text = concatStringsSep " "
