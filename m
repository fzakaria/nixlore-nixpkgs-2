From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Wed, 25 May 2022 22:23:20 +0000
Message-ID: <174446.rc882161074@nixpkgs.nixlore.dev>
In-Reply-To: <174446.patch.829167bd27d6@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.patch.829167bd27d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r882161074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routedns.nix b/nixos/modules/services/networking/routedns.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # Prefer the config file over settings if both are set.
> +    services.routedns.configFile = mkDefault (settingsFormat.generate "routedns.toml" cfg.settings);
> +
> +    systemd.services.routedns = {
> +      description = "RouteDNS - DNS stub resolver, proxy and router";
> +      after = ["network.target"]; # in case a bootstrap resolver is used, this might fail a few times until the respective server is actually reachable
> +      wantedBy = ["multi-user.target"];
> +      wants = ["network-online.target"];

```suggestion
      wants = ["network.target"];
```
network-online does not mean we have internet connection
