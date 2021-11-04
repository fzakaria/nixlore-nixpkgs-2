From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/hadoop: Add HA services and HTTPFS
Date: Thu, 04 Nov 2021 05:40:36 +0000
Message-ID: <144239.rc742552221@nixpkgs.nixlore.dev>
In-Reply-To: <144239.rc742547886@nixpkgs.nixlore.dev>
References: <144239@nixpkgs.nixlore.dev> <144239.rc742547886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144239#discussion_r742552221
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hdfs.nix b/nixos/modules/services/cluster/hadoop/hdfs.nix
> @@ -34,34 +37,54 @@ in
> [...]
> +      inherit restartIfChanged;
> +      openFirewall = mkOption {
>          type = types.bool;
> -        default = false;
> +        default = true;
>          description = ''
> -          Whether to run the HDFS DataNode
> +          Open firewall ports for datanode

See line 117 for ports. If you are suggesting that the option description should list opened ports, please see other modules for the current convention of the description of "openFirewall" options.
