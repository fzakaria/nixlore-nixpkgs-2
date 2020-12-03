From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 03 Dec 2020 11:56:27 +0000
Message-ID: <105739.rc535160327@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r535160327
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,129 @@
> [...]
> +      "d '${dataDir}' - nomad nomad - -"
> +    ];
> +
> +    systemd.services.nomad = {
> +      description = "A Distributed, Highly Available, Datacenter-Aware Scheduler";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      restartTriggers = [ "/etc/nomad.json" "/etc/nomad-addrs.json" ];

This does nothing. `restartTriggers` is meant to be entirely arbitrary text that will change when a restart is required. If you include the store path of the config file you will achieve what you want.
