From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Sun, 08 Aug 2021 23:58:21 +0000
Message-ID: <133189.rc684848439@nixpkgs.nixlore.dev>
In-Reply-To: <133189.r724949593@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev> <133189.r724949593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#discussion_r684848439
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/influxdb.nix b/nixos/modules/services/monitoring/prometheus/exporters/influxdb.nix
> @@ -29,6 +29,8 @@ in
>          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
>          --influxdb.sample-expiry ${cfg.sampleExpiry} ${concatStringsSep " " cfg.extraFlags}
>        '';
> +      # Need to write to disk
> +      ProtectSystem = true;

That explanation is too generic for my taste. Needs to write where? And why is `ReadWritePaths` not sufficient?
