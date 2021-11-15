From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: set aggressive default values
Date: Mon, 15 Nov 2021 13:17:24 +0000
Message-ID: <125376.rc749317933@nixpkgs.nixlore.dev>
In-Reply-To: <125376.patch.04520439da06@nixpkgs.nixlore.dev>
References: <125376@nixpkgs.nixlore.dev> <125376.patch.04520439da06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125376#discussion_r749317933
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -82,8 +82,8 @@ in {
>      environment = {
>        etc."mbpfan.conf".text = ''
>          [general]
> -        min_fan_speed = ${toString cfg.minFanSpeed}
> -        max_fan_speed = ${toString cfg.maxFanSpeed}
> +        min_fan1_speed = ${toString cfg.minFanSpeed}
> +        max_fan1_speed = ${toString cfg.maxFanSpeed}

These shouldn't be added unless the options are set. Autodetection is probably better than risking specifying improper defaults.
