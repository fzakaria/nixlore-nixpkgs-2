From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:45:09 +0000
Message-ID: <171949.rc939707490@nixpkgs.nixlore.dev>
In-Reply-To: <171949.rc939703530@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.rc939703530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939707490
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
> @@ -0,0 +1,200 @@
> [...]
> +          HADOOP_USER_NAME=hdfs ${cfg.package}/bin/hdfs --config ${hadoopConf} dfs -chown hbase ${cfg.hbase.rootdir}
> +        '';
> +
> +        serviceConfig = {
> +          User = "hbase";
> +          SyslogIdentifier = "hbase-master";
> +          ExecStart = "${cfg.hbase.package}/bin/hbase --config ${hadoopConf} " +
> +                      "master start";

This pattern is followed in multiple places across multiple modules, a lot of which are untouched by this PR. Might be worth changing in the future, not planning to do it in this PR. As far as I can tell, the original author of the hadoop module did this to limit the line width.
