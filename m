From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Mon, 26 Apr 2021 09:19:58 +0000
Message-ID: <120568.rc620119776@nixpkgs.nixlore.dev>
In-Reply-To: <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r620119776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,96 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.adguardhome = {
> +      description = "AdGuard Home: Network-level blocker";
> +      after = [ "syslog.target" "network-online.target" ];

```suggestion
      after = [ "syslog.target" "network.target" ];
```

The program should graceful handle not connection.
