From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Mon, 28 Aug 2023 02:01:09 +0000
Message-ID: <205165.rc1306824883@nixpkgs.nixlore.dev>
In-Reply-To: <205165.rc1306689073@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev> <205165.rc1306689073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#discussion_r1306824883
X-GitHub-Login: Frostman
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

I think `nvme` is an okay name for it and having it in a separate group wouldn't hurt and will not imperceptibly add permissions to existing services/users using the `disk` group. We should have it outside of the exporter in that case and unconditional, right?
