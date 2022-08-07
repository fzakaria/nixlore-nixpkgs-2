From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:08:17 +0000
Message-ID: <171949.rc939703409@nixpkgs.nixlore.dev>
In-Reply-To: <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939703409
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +        preStart = mkIf cfg.hbase.master.initHDFS ''
> +          HADOOP_USER_NAME=hdfs ${cfg.package}/bin/hdfs --config ${hadoopConf} dfsadmin -safemode wait
> +          HADOOP_USER_NAME=hdfs ${cfg.package}/bin/hdfs --config ${hadoopConf} dfs -mkdir -p ${cfg.hbase.rootdir}
> +          HADOOP_USER_NAME=hdfs ${cfg.package}/bin/hdfs --config ${hadoopConf} dfs -chown hbase ${cfg.hbase.rootdir}
> +        '';
> +
> +        serviceConfig = {

can some permission be removed safely from this service (and the others)? eg full filesystem access may not be necessary, or access to processes of others in proc. (cf `systemd-analyze security`)
