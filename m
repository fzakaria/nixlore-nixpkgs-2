From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Sun, 27 Aug 2023 20:43:51 +0000
Message-ID: <205165.rc1306720303@nixpkgs.nixlore.dev>
In-Reply-To: <205165.rc1306689073@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev> <205165.rc1306689073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#discussion_r1306720303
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

Well, but what about my response to that two comments below? We have devices where you can do _all_ the non-reading-bytes things, except for creating and destroying namespaces and they are group-owned by `disk` (the individual namespace devices). The boundary between namespace devices and controller devices seems to be very arbitrary: similarly one could argue that access do the devices that contain partition tables should not be given to `disk`, because that's morally equivalent to creating namespaces (it's also repartitioning a device after a fashion).

I would be very happy with something other than `disk` _if we had a good definition of what `disk` should allow and stuck to it_. The "it should only allow access to byte reading and writing" approach is infeasible to follow for SATA, PATA, and probably other mass storage: they all also allow an opener of the device (and all its partitions) access to many of the commands related to smart status, readahead configuration, etc. via ioctls.
