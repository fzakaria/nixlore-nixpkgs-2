From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Sun, 27 Aug 2023 16:12:03 +0000
Message-ID: <205165.rc1306689073@nixpkgs.nixlore.dev>
In-Reply-To: <205165.patch.f7d9f11c74ce@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev> <205165.patch.f7d9f11c74ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#discussion_r1306689073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -183,6 +183,9 @@ let
>          "ip46tables -A nixos-fw ${conf.firewallFilter} "
>          "-m comment --comment ${name}-exporter -j nixos-fw-accept"
>        ]);
> +      services.udev.extraRules = mkIf ("${name}" == "smartctl") ''
> +        SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", GROUP="disk"

I would be fine with a dedicated `rawio` group here. The `disk` group already offers something else.
