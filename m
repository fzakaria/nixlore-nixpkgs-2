From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/hadoop: Add HA services and HTTPFS
Date: Thu, 04 Nov 2021 05:51:47 +0000
Message-ID: <144239.rc742555493@nixpkgs.nixlore.dev>
In-Reply-To: <144239.rc742548189@nixpkgs.nixlore.dev>
References: <144239@nixpkgs.nixlore.dev> <144239.rc742548189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144239#discussion_r742555493
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hdfs.nix b/nixos/modules/services/cluster/hadoop/hdfs.nix
> @@ -96,15 +120,79 @@ in
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        inherit (cfg.hdfs.journalnode) restartIfChanged;
> +
> +        serviceConfig = {
> +          User = "hdfs";
> +          SyslogIdentifier = "hdfs-journalnode";
> +          ExecStart = "${cfg.package}/bin/hdfs --config ${hadoopConf} journalnode";
> +          Restart = "always";

If you're concerned about the services rapidly restarting on failure, the JVM is slow enough to start up that adding a restartdelay here will achieve nothing.
