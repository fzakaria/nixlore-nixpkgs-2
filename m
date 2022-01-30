From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus.exporters.smartctl: fixes
Date: Sun, 30 Jan 2022 03:01:45 +0000
Message-ID: <156998.rc795118850@nixpkgs.nixlore.dev>
In-Reply-To: <156998.patch.12c26aca1fd5@nixpkgs.nixlore.dev>
References: <156998@nixpkgs.nixlore.dev> <156998.patch.12c26aca1fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156998#discussion_r795118850
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
> @@ -41,13 +42,23 @@ in {
>    serviceOpts = {
>      serviceConfig = {
>        AmbientCapabilities = [
> +        "CAP_RAW_SYSIO"
>          "CAP_SYS_ADMIN"
>        ];
>        CapabilityBoundingSet = [
> +        "CAP_RAW_SYSIO"

Shouldn't this be `CAP_SYS_RAWIO`?
