From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nzbget: add declarative configuration
Date: Sun, 15 Aug 2021 17:13:15 +0000
Message-ID: <134252.patch.6b8afab5f57b@nixpkgs.nixlore.dev>
In-Reply-To: <134252@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252/commits/6b8afab5f57b6c2df640ce93fc90501acd7d2f3b
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 50 ++++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 715ec891cd68..668179023a99 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -6,7 +6,12 @@ let
   cfg = config.services.nzbget;
   pkg = pkgs.nzbget;
   stateDir = "/var/lib/nzbget";
-  configFile = "${stateDir}/nzbget.conf";
+  configFile = if cfg.declarativeConfig == null then
+                 "${stateDir}/nzbget.conf"
+               else
+                 "/run/nzbget/nzbget.conf";
+  declarativeConfigFile = pkgs.writeText "nzbget.conf" (generators.toKeyValue {} cfg.declarativeConfig);
+  defaultConfigFile = "${pkg}/share/nzbget/nzbget.conf";
   configOpts = concatStringsSep " " (mapAttrsToList (name: value: "-o ${name}=${value}") nixosOpts);
 
   nixosOpts = {
@@ -50,6 +55,26 @@ in
         default = "nzbget";
         description = "Group under which NZBGet runs";
       };
+
+      declarativeConfig = mkOption {
+        type = with types; nullOr (attrsOf (oneOf [ int str ]));
+        default = null;
+        description = ''
+          NZBGet configuration options, if used the configuration cannot be
+          modified by NZBGet.
+        '';
+      };
+
+      appendConfigFile = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          NZBGet config file that is added to and overwrites the declarative
+          configuration. This can be useful for specifying passwords or other
+          secrets. This option is ignored if <option>declarativeConfig</option>
+          is unset.
+        '';
+      };
     };
   };
 
@@ -64,10 +89,27 @@ in
         unrar
         p7zip
       ];
-      preStart = ''
+      preStart = if cfg.declarativeConfig == null then ''
         if [ ! -f ${configFile} ]; then
           ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${configFile}
         fi
+      '' else ''
+        set -u
+        # parse config files in order overwriting options and dump the resulting configuration
+        IFS='
+        '
+        declare -A options
+        for file in ${
+          escapeShellArgs ([ defaultConfigFile declarativeConfigFile ]
+                           ++ optional (cfg.appendConfigFile != null) cfg.appendConfigFile)
+        }; do
+          while read -r line; do
+            [[ $line =~ ^# || $line =~ ^\ *$ ]] || options["''${line%%=*}"]="$line"
+          done < "$file"
+        done
+        for line in "''${options[@]}"; do
+          printf '%s\n' "$line"
+        done | install -m 0400 /dev/stdin ${configFile}
       '';
 
       serviceConfig = {
@@ -77,8 +119,10 @@ in
         Group = cfg.group;
         UMask = "0002";
         Restart = "on-failure";
-        ExecStart = "${pkg}/bin/nzbget --server --configfile ${stateDir}/nzbget.conf ${configOpts}";
+        ExecStart = "${pkg}/bin/nzbget --server --configfile ${configFile} ${configOpts}";
         ExecStop = "${pkg}/bin/nzbget --quit";
+      } // optionalAttrs (cfg.declarativeConfig != null) {
+        RuntimeDirectory = "nzbget";
       };
     };
 
