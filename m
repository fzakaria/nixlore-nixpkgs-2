From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 11:45:39 +0000
Message-ID: <97372.rc486991028@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r486727298@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r486727298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r486991028
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +        DynamicUser = "yes";
> +        RuntimeDirectory = "timescale-prometheus";
> +        StateDirectory = "timescale-prometheus";
> +        StateDirectoryMode = "0700";
> +        PrivateDevices = true;
> +        # Sandboxing
> +        CapabilityBoundingSet = "CAP_NET_RAW CAP_NET_ADMIN";
> +        ProtectSystem = "strict";

Implied by `DynamicUser`.
