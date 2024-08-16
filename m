From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Fri, 16 Aug 2024 17:17:15 +0000
Message-ID: <205165.rc1720110453@nixpkgs.nixlore.dev>
In-Reply-To: <205165.rc1306689073@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev> <205165.rc1306689073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#discussion_r1720110453
X-GitHub-Login: bjornfor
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

> Well, we need to set (via an udev rule) the group owner on nvme devices to something. You can't set it to two different values (udev rules don't really support POSIX ACLs), so setting it to something smartctl-exporter-specific would conflict with anyone else trying to use this.

https://github.com/NixOS/nixpkgs/pull/333961 uses a smartctl_exporter specific group and POSIX ACL in the udev rule. The result is we can keep the base/standard `root:root` ownership of the NVMe device nodes while simultaneously giving smartctl_exporter access. I think this is a pretty clean solution, withouth side effects (AFAICT).
