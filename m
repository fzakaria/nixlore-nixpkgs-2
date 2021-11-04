From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/hadoop: Add HA services and HTTPFS
Date: Thu, 04 Nov 2021 05:54:36 +0000
Message-ID: <144239.rc742556341@nixpkgs.nixlore.dev>
In-Reply-To: <144239.rc742548309@nixpkgs.nixlore.dev>
References: <144239@nixpkgs.nixlore.dev> <144239.rc742548309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144239#discussion_r742556341
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hdfs.nix b/nixos/modules/services/cluster/hadoop/hdfs.nix
> @@ -96,15 +120,79 @@ in
> [...]
> +      systemd.services.hdfs-httpfs = {
> +        description = "Hadoop httpfs";
> +        wantedBy = [ "multi-user.target" ];
> +        inherit (cfg.hdfs.httpfs) restartIfChanged;
> +
> +        environment = {
> +          HTTPFS_TEMP = cfg.hdfs.httpfs.tempPath;
> +        };

ah, thanks for pointing that out. I had to add a few more envs when testing, forgot to collapse this once I removed them.
