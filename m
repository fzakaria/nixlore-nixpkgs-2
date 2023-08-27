From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Sun, 27 Aug 2023 17:04:41 +0000
Message-ID: <205165.rc1306695140@nixpkgs.nixlore.dev>
In-Reply-To: <205165.rc1306689073@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev> <205165.rc1306689073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#discussion_r1306695140
X-GitHub-Login: robryk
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

I'm not convinced that `disk` is different, and I think that `rawio` would be misleading. TTBOMK the only interesting thing offered by top-level devices (as opposed to namespace devices, which are group `disk`) is creation and management of namespaces. I don't think that's "raw I/O" by any stretch. (Note that namespace devices do offer quering of smart status, but `smartctl --scan` will query the top-level ones. Arguably that's a sound choice, because smart status is per-device and not per-namespace)
