From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/40] ipfs-cluster: fix braces and add to module list
Date: Sat, 17 Oct 2020 20:13:44 +0000
Message-ID: <100871.patch.c91b1d56f556@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/c91b1d56f55620b7c46f2ae406f52f09f1ddc095
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                          |  1 +
 .../services/network-filesystems/ipfs-cluster.nix      | 10 ++++++----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3fd0e1ffde04..32b2e1daacb9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -622,6 +622,7 @@
   ./services/network-filesystems/glusterfs.nix
   ./services/network-filesystems/kbfs.nix
   ./services/network-filesystems/ipfs.nix
+  ./services/network-filesystems/ipfs-cluster.nix
   ./services/network-filesystems/netatalk.nix
   ./services/network-filesystems/nfsd.nix
   ./services/network-filesystems/openafs/client.nix
diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 624cb9f80ee9..4359ab5323fe 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -30,8 +30,8 @@ in {
         default = "/var/lib/ipfs";
         description = "The data dir for ipfs-cluster";
       };
-  	};
- };
+    };
+  };
 
 
   ###### implementation
@@ -48,5 +48,7 @@ in {
         ExecStart = ["" "${pkgs.ipfs}/bin/ipfs daemon ${ipfsFlags}"];
         User = cfg.user;
         Group = cfg.group;
-			};
-	};
+      };
+    };
+  };
+}
