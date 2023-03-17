From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:27:41 +0000
Message-ID: <219942.rc1139820691@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139820691
X-GitHub-Login: illustris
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

https://docs.cloudera.com/HDPDocuments/HDP3/HDP-3.1.5/administration/content/adg_druid-ports.html

From the docs here, it looks like druid mm only needs ports 8091 and 8100–8199.
