From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 17:57:17 +0000
Message-ID: <171949.rc939702217@nixpkgs.nixlore.dev>
In-Reply-To: <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939702217
X-GitHub-Login: pennae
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

would argue that `commas` is not a good type and `listOf str` (maybe with an apply function that merges them) should be used instead
