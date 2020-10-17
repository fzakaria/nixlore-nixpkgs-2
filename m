From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/40] ipfs-cluster: fix cluster var name and fix paths
Date: Sat, 17 Oct 2020 20:14:16 +0000
Message-ID: <100871.patch.9e0d1e7432fa@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/9e0d1e7432fa4559cb667113636c007fbc2e3f26
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/ipfs-cluster.nix        | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index ca0154b2d370..a5528e51ad13 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -58,10 +58,10 @@ in {
           <citerefentry><refentrytitle>systemd.exec</refentrytitle>
           <manvolnum>5</manvolnum></citerefentry>. For example:
           <programlisting>
-          IPFS_CLUSTER_SECRET=<replaceable>...</replaceable>
+          CLUSTER_SECRET=<replaceable>...</replaceable>
           </programlisting>
 
-          if null, a new secret will be generated on first run
+          if null, a new secret will be generated on first run.
         '';
       };
     };
@@ -97,9 +97,8 @@ in {
     };
 
     systemd.services.ipfs-cluster = {
-      path = [ "/run/wrappers" pkgs.ipfs-cluster ];
-      environment.IPFS_PATH = cfg.dataDir;
-      wantedBy = [ "default.target" ];
+      environment.IPFS_CLUSTER_PATH = cfg.dataDir;
+      wantedBy = [ "multi-user.target" ];
 
       wants = [ "ipfs-cluster-init.service" ];
       after = [ "ipfs-cluster-init.service" ];
