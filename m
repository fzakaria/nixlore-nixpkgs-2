From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] ipfs-cluster: fix secret handling
Date: Sat, 17 Oct 2020 20:14:15 +0000
Message-ID: <100871.patch.6fd58c4ea4ec@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/6fd58c4ea4ecf2a0ded281715db5f9a0e73f1728
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../network-filesystems/ipfs-cluster.nix      | 32 ++++++++-----------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 337b4dc22cb2..ca0154b2d370 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -50,20 +50,20 @@ in {
         description = "Peer addresses to initialize with on first run.";
       };
 
-      secret = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description =
-          "Secret for an existing cluster; if null, a new secret is generated.";
-      };
-
       secretFile = mkOption {
         type = types.nullOr types.path;
         default = null;
-        description =
-          "File containing the secret - 'secret' and 'secretFile' should not both be set.";
+        description = ''
+          File containing the cluster secret in the format of EnvironmentFile as described by
+          <citerefentry><refentrytitle>systemd.exec</refentrytitle>
+          <manvolnum>5</manvolnum></citerefentry>. For example:
+          <programlisting>
+          IPFS_CLUSTER_SECRET=<replaceable>...</replaceable>
+          </programlisting>
+
+          if null, a new secret will be generated on first run
+        '';
       };
-
     };
   };
 
@@ -76,17 +76,9 @@ in {
     systemd.tmpfiles.rules =
       [ "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -" ];
 
-    systemd.packages = [ pkgs.ipfs-cluster pkgs.coreutils ];
-
     systemd.services.ipfs-cluster-init = {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
-      environment = {
-        IPFS_CLUSTER_PATH = cfg.dataDir;
-        CLUSTER_SECRET = if (cfg.secret != null) then
-          cfg.secret elseif (secretFile != null) readFile cfg.secretFile
-        else
-          null;
-      };
+      environment.IPFS_CLUSTER_PATH = cfg.dataDir;
       wantedBy = [ "default.target" ];
 
       serviceConfig = if cfg.consensus == null then
@@ -117,6 +109,8 @@ in {
           [ "" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service daemon" ];
         User = cfg.user;
         Group = cfg.group;
+      } // optionalAttrs (cfg.secretFile != null) {
+        EnvironmentFile = cfg.secretFile;
       };
     };
   };
