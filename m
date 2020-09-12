From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sat, 12 Sep 2020 03:05:56 +0000
Message-ID: <97372.rc487359330@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc486990092@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc486990092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487359330
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +        TS_PROM_MIGRATE = "${toString cfg.migrate}";
> +        TS_PROM_SCHEDULED_ELECTION_INTERVAL = "${toString cfg.scheduled-election-interval}";
> +        TS_PROM_TPUT_REPORT = "${toString cfg.tput-report}";
> +        TS_PROM_WEB_LISTEN_ADDRESS = "${toString cfg.web-listen-address}";
> +        TS_PROM_WEB_TELEMETRY_PATH = "${toString cfg.web-telemetry-path}";
> +      };
> +
> +      script = "

`script` usage:
```
exec ${cfg.package}/bin/example \
  ${optionalString (cfg.passwordFile != null) "--password $(<${cfg.passwordFile})"}
```
- [x] no leak to store
- [x] no leak to process list (ps auxwww | grep password)

---

`serviceConfig.ExecStart` usage:
```
${cfg.package}/bin/example \
  ${optionalString (cfg.passwordFile != null) "--password $(head -n 1 ${cfg.passwordFile})"}
```
- [x] no leak to store
- [x] no leak to process list (ps auxwww | grep password)
