From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 10 Dec 2020 15:18:21 +0000
Message-ID: <105739.rc540252883@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r540252883
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,74 @@
> [...]
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      restartTriggers = [ environment.etc."nomad.json".source ];
> +
> +      serviceConfig = {
> +        DynamicUser = cfg.dropPrivileges;
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json";

I think we need the config directory option as well here so that an application can add additional config without having to change the unit.
