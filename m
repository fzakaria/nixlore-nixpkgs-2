From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 09 Dec 2020 00:45:34 +0000
Message-ID: <105739.rc538918186@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc535160327@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc535160327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r538918186
X-GitHub-Login: lovesegfault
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

I think I'm doing the right thing now by referencing the `.source`
