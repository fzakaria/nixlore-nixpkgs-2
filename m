From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 05 Mar 2023 17:25:52 +0000
Message-ID: <218545.rc1125704155@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1125704155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,341 @@
> [...]
> +    };
> +  };
> +  generateServerUnit = name: serverCfg: {
> +    name = "wstunnel-server-${name}";
> +    value = {
> +      description = "wstunnel server - ${name}";
> +      requires = [ "network-online.target" ];
> +      after = [ "network.target" "network-online.target" ];

```suggestion
      requires = [ "network.target" "network-online.target" ];
      after = [ "network.target" "network-online.target" ];
```
