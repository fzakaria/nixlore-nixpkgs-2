From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:25:40 +0000
Message-ID: <171949.rc939705397@nixpkgs.nixlore.dev>
In-Reply-To: <171949.rc939702217@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.rc939702217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939705397
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
> @@ -0,0 +1,200 @@
> [...]
> +        default = "/hbase";
> +      };
> +      zookeeperQuorum = mkOption {
> +        description = ''
> +          This option will set "hbase.zookeeper.quorum" in hbase-site.xml.
> +          Comma separated list of servers in the ZooKeeper ensemble.
> +        '';
> +        type = with types; nullOr commas;

The zookeeper connection string is something that can be reused (or inherited from) elsewhere in its comma separated string form. If anyone wants to concatMap a list, it can be done outside the module. Will not be changing this.
