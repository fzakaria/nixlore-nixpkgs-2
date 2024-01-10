From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Wed, 10 Jan 2024 20:12:12 +0000
Message-ID: <231684.rc1447918194@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1447918194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,406 @@
> [...]
> +      recommendedGzipSettings = mkDefault true;
> +      recommendedOptimisation = mkDefault true;
> +      recommendedProxySettings = mkDefault true;
> +      recommendedTlsSettings = mkDefault true;
> +      virtualHosts.${cfg.nginx.domain} = {
> +        # https://docs.pretalx.org/administrator/installation.html#step-7-ssl
> +        extraConfig = ''
> +          gzip off;

```suggestion
```
I don't see a reason in the upstream docs why this should be disabled, so I would leave it out for now.
