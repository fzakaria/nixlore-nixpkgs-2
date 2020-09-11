From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 11:48:38 +0000
Message-ID: <97372.rc486992371@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r486727298@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r486727298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r486992371
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +        Group = "timescale-prometheus";
> +        DynamicUser = "yes";
> +        RuntimeDirectory = "timescale-prometheus";
> +        StateDirectory = "timescale-prometheus";
> +        StateDirectoryMode = "0700";
> +        PrivateDevices = true;
> +        # Sandboxing
> +        CapabilityBoundingSet = "CAP_NET_RAW CAP_NET_ADMIN";

Not overly important, and I don't know for sure, but I'm going to guess that a list is preferred here:
```suggestion
        CapabilityBoundingSet = [ "CAP_NET_RAW" "CAP_NET_ADMIN" ];
```
