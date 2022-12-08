From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 16:58:03 +0000
Message-ID: <205123.rc1043587024@nixpkgs.nixlore.dev>
In-Reply-To: <205123.patch.4848003a6657@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev> <205123.patch.4848003a6657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#discussion_r1043587024
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix b/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix
> @@ -24,7 +24,12 @@ buildGoModule rec {
> [...]
> 
>    meta = with lib; {
> -    description = "Export smartctl statistics for Prometheus";
> +    description = ''
> +      Export smartctl statistics for Prometheus
> +
> +      To fix permissions for scanning NVMe devices, add a similar udev rule to <literal>services.udev.extraRules</literal>:
> +      <literal>SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", GROUP="disk"</literal>

I think we should just set up the rule if the exporter gets enabled, if it makes auto-discovery work properly.
