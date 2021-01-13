From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 13 Jan 2021 04:21:45 +0000
Message-ID: <105739.rc556253544@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc540252883@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc540252883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r556253544
X-GitHub-Login: nh2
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

This is the only request that I haven't had time to implement/test yet.

Would you mind giving a shot at it @cpcloud, doing it as in your consul PR?
