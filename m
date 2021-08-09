From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Mon, 09 Aug 2021 10:50:53 +0000
Message-ID: <133189.rc685091686@nixpkgs.nixlore.dev>
In-Reply-To: <133189.rc684848439@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev> <133189.rc684848439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#discussion_r685091686
X-GitHub-Login: erdnaxe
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

When I initially added `ProtectSystem = "strict";` for all exporter, this exporter broke. `ProtectSystem = "full";` was also broken. I tested it this morning and now it seems to work with `ProtectSystem = "strict";`...
I believe the test failed yesterday because my laptop was lagging too much, if I encounter this problem again I might try to add a sleep in the test.
