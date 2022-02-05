From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 05 Feb 2022 05:29:16 +0000
Message-ID: <156113.rc799983398@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790108193@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790108193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r799983398
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -0,0 +1,119 @@
> [...]
> +          mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
> +
> +        DynamicUser = true;
> +        PrivateDevices = true;
> +        ProtectHome = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;

For a network-facing service I'd go as far as suggest using `systemd.services.rmfakecloud.confinement` which works well for this service: http://cgit.notk.org/asmadeus/nixos-config.git/tree/profiles/rmfakecloud.nix
(But happy to keep it locally though, it doesn't like DynamicUser...)
