From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Sat, 07 Jan 2023 16:04:54 +0000
Message-ID: <209506.rc1064019653@nixpkgs.nixlore.dev>
In-Reply-To: <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev> <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#discussion_r1064019653
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -208,7 +210,7 @@ in
>          wants = [ "network.target" ];
>          before = [ "network-online.target" ];
>  
> -        restartTriggers = [ exitHook ];
> +        restartTriggers = optional (config.services.ntp.enable || config.services.openntpd.enable || config.services.chrony.enable || cfg.runHook != "") [ exitHook ];

I would just add it unconditionally, at worse it will never trigger a restart.
