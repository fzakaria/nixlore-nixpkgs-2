From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hbase: add thrift and rest servers
Date: Thu, 02 Mar 2023 09:16:00 +0000
Message-ID: <215835.rc1122797626@nixpkgs.nixlore.dev>
In-Reply-To: <215835.rc1114346106@nixpkgs.nixlore.dev>
References: <215835@nixpkgs.nixlore.dev> <215835.rc1114346106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215835#discussion_r1122797626
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
> @@ -5,11 +5,89 @@ let
> [...]
> +      default = false;
> +      description = mdDoc "Restart ${name} con config change.";
> +    };
> +
> +    extraFlags = mkOption {
> +      type = with types; listOf str;
> +      default = [];
> +      description = mdDoc "Extra flags for the ${name} service.";

I'm not sure you can directly pass JVM flags as command line args. I'll add an example HBase flag.
