From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 31 Jul 2022 17:57:22 +0000
Message-ID: <171949.rc934020008@nixpkgs.nixlore.dev>
In-Reply-To: <171949.rc928085694@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.rc928085694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r934020008
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
> @@ -0,0 +1,200 @@
> [...]
> +          Restart = "always";
> +        };
> +      };
> +
> +      services.hadoop.hbaseSiteInternal."hbase.rootdir" = cfg.hbase.rootdir;
> +
> +      networking.firewall.allowedTCPPorts = (mkIf cfg.hbase.master.openFirewall [
> +        16000 16010

Someday™️
It's a lot of work, either involving manually making and updating options for every single port Hadoop opens, or extracting default XMLs out of the jars and parsing them to generate port configs.
