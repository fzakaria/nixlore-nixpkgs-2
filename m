From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/hadoop: add HADOOP_CONF_DIR to env
Date: Sat, 08 Jan 2022 13:15:31 +0000
Message-ID: <154004.patch.c82d48913f58@nixpkgs.nixlore.dev>
In-Reply-To: <154004@nixpkgs.nixlore.dev>
References: <154004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154004/commits/c82d48913f581a5c878e9f31075c23563f92b9a3
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/hadoop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/cluster/hadoop/default.nix b/nixos/modules/services/cluster/hadoop/default.nix
index a1a95fe31cac..0adedaf1906b 100644
--- a/nixos/modules/services/cluster/hadoop/default.nix
+++ b/nixos/modules/services/cluster/hadoop/default.nix
@@ -169,6 +169,7 @@ with lib;
         etc."hadoop-conf".source = let
           hadoopConf = "${import ./conf.nix { inherit cfg pkgs lib; }}/";
         in "${hadoopConf}";
+        variables.HADOOP_CONF_DIR = "/etc/hadoop-conf/";
       };
     })
 
