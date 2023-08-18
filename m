From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-agent: init module from distrobuilder generator
Date: Fri, 18 Aug 2023 18:01:17 +0000
Message-ID: <248398.rc1298718876@nixpkgs.nixlore.dev>
In-Reply-To: <248398.patch.00d5b2882681@nixpkgs.nixlore.dev>
References: <248398@nixpkgs.nixlore.dev> <248398.patch.00d5b2882681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248398#discussion_r1298718876
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd-agent.nix b/nixos/modules/virtualisation/lxd-agent.nix
> @@ -0,0 +1,91 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # https://github.com/lxc/distrobuilder/blob/f77300bf7d7d5707b08eaf8a434d647d1ba81b5d/generators/lxd-agent.go#L108-L125
> +    systemd.services.lxd-agent = {
> +      enable = true;
> +      wantedBy = ["multi-user.target"];
> +      path = [pkgs.kmod pkgs.util-linux];

```suggestion
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.kmod pkgs.util-linux ];
```
