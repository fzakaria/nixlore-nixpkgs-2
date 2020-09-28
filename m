From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Mon, 28 Sep 2020 10:17:34 +0000
Message-ID: <98734.rc495834708@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495834708
X-GitHub-Login: ento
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

Oh! If zerobin is considered a `networking/` service, then the package definition can be also under `pkgs/applications/networking/`.
