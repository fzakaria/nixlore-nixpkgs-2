From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 12:27:22 +0000
Message-ID: <148543.rc762421482@nixpkgs.nixlore.dev>
In-Reply-To: <148543.rc762370681@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev> <148543.rc762370681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#discussion_r762421482
X-GitHub-Login: vcunat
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

With just `CAP_NET_BIND_SERVICE` I agree there's not much point in dropping it after startup.  A different situation is if someone wanted to use the [XDP feature](https://www.knot-dns.cz/docs/3.1/singlehtml/#mode-xdp-pre-requisites), as it requires very powerful capabilities.  But that's just for high-performance deployments; I don't expect it really needs to have an option in the module.
