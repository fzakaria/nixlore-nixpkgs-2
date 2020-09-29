From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Tue, 29 Sep 2020 10:29:08 +0000
Message-ID: <98734.rc496610545@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc495834708@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc495834708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r496610545
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerobin.nix b/nixos/modules/services/networking/zerobin.nix
> @@ -88,7 +88,7 @@ in
>          enable = true;
>          after = [ "network.target" ];
>          wantedBy = [ "multi-user.target" ];
> -        serviceConfig.ExecStart = "${pkgs.pythonPackages.zerobin}/bin/zerobin ${cfg.listenAddress} ${toString cfg.listenPort} false ${cfg.user} ${cfg.group} ${zerobin_config}";
> +        serviceConfig.ExecStart = "${pkgs.zerobin}/bin/zerobin ${cfg.listenAddress} ${toString cfg.listenPort} false ${cfg.user} ${cfg.group} ${zerobin_config}";

@ento I've moved to `zerobin` to `pkgs/applications/networking/` as you suggested
