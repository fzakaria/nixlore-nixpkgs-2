From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 01:59:38 +0000
Message-ID: <148543.rc762370681@nixpkgs.nixlore.dev>
In-Reply-To: <148543.patch.67f102d8d8de@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev> <148543.patch.67f102d8d8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#discussion_r762370681
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -98,17 +98,52 @@ in {
> [...]
> +        Group = "knot";
> +
> +        AmbientCapabilities = [
> +          "CAP_NET_BIND_SERVICE"
> +        ];
> +        CapabilityBoundingSet = [
> +          "CAP_NET_BIND_SERVICE"
> +        ];

Dropped `CAP_SETPCAP` since we run unprivileged anyway, and I assume knot does something similar to kresd, for which I don't see the point of carrying this capability.

> CAP_SETPCAP when this capability is available, kresd drops any extra capabilities after the daemon successfully starts when running as a non-root user.

https://knot-resolver.readthedocs.io/en/stable/config-no-systemd-privileges.html
