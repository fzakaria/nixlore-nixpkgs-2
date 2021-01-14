From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 14 Jan 2021 12:47:18 +0000
Message-ID: <105739.rc557369815@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc543385225@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc543385225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557369815
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,74 @@
> [...]
> +        LimitNOFILE = 65536;
> +        LimitNPROC = "infinity";
> +        OOMScoreAdjust = -1000;
> +        Restart = "on-failure";
> +        RestartSec = 2;
> +        StartLimitBurst = 3;
> +        StartLimitIntervalSec = 10;
> +        StateDirectory = "nomad";

That is a good question. I think that what you did is probably more obvious from a documentation perspective.
