From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netdata: bring RFC42 to health configuration
Date: Wed, 08 Mar 2023 17:41:29 +0000
Message-ID: <220047.rc1129825002@nixpkgs.nixlore.dev>
In-Reply-To: <220047.patch.9f010a64b734@nixpkgs.nixlore.dev>
References: <220047@nixpkgs.nixlore.dev> <220047.patch.9f010a64b734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220047#discussion_r1129825002
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -169,18 +237,171 @@ in {
> [...]
> +      [{
> +        assertion = cfg.config != { } -> cfg.configText == null;
> +        message = "Cannot specify both config and configText";
> +      }];
> 
>      environment.etc."netdata/netdata.conf".source = configFile;
>      environment.etc."netdata/conf.d".source = configDirectory;
> +    environment.etc."netdata/health.d/nixos.conf".text = health.stringify cfg.health;

Maybe it would be better to rename it `health.conf` ?
