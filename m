From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet: fix systemd service config
Date: Sun, 19 Dec 2021 07:36:56 +0000
Message-ID: <151269.rc771909464@nixpkgs.nixlore.dev>
In-Reply-To: <151269.patch.202373b03c7f@nixpkgs.nixlore.dev>
References: <151269@nixpkgs.nixlore.dev> <151269.patch.202373b03c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151269#discussion_r771909464
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
> @@ -155,7 +155,7 @@ in
>        description = "GNUnet";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      restartTriggers = [ configFile ];
> +      restartTriggers = [ "/etc/gnunet.conf" ];

Using `/etc/gnunet.conf` would never trigger restarts because it is a constant string and hence does not change this unit file.

```suggestion
      restartTriggers = [ config.environment.etc."gnunet.conf".source ];
```
