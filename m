From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 12:53:00 +0000
Message-ID: <148543.rc762423749@nixpkgs.nixlore.dev>
In-Reply-To: <148543.rc762370681@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev> <148543.rc762370681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#discussion_r762423749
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

Yes, but in that case I read that you will also need several other capabilities, which ultimately could become a knob, if someone is interested. I'm not.

https://www.knot-dns.cz/docs/3.0/singlehtml/#mode-xdp-pre-requisites
