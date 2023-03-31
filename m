From: "vsharathchandra" <vsharathchandra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 31 Mar 2023 19:11:15 +0000
Message-ID: <219942.rc1154808820@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1139820691@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1139820691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1154808820
X-GitHub-Login: vsharathchandra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,210 @@
> [...]
> +        services.druid.middleManager.internalConfig."druid.indexer.runner.javaOpts" =
> +          (attrByPath [ "druid.indexer.runner.javaOpts" ] "" cfg.middleManager.config) + " -Dlog4j.configurationFile=file:${cfg.log4j}";
> +        networking.firewall.allowedTCPPortRanges =
> +          if (attrByPath [ "openFirewall" ] false cfg.middleManager.config) then
> +            ([
> +              {
> +                from = 8100;
> +                to = 65535;

According to the [offical docs](https://druid.apache.org/docs/latest/configuration/index.html#middlemanager-and-peons) , the startPort and endPort default values are 8100 and 65535.
