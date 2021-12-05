From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Sun, 05 Dec 2021 11:59:29 +0000
Message-ID: <147714.rc762551757@nixpkgs.nixlore.dev>
In-Reply-To: <147714.rc762470910@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev> <147714.rc762470910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#discussion_r762551757
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/powerdns-admin.nix b/nixos/modules/services/web-apps/powerdns-admin.nix
> @@ -0,0 +1,147 @@
> [...]
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        BindReadOnlyPaths = [
> +          "/nix/store"
> +          "-/etc/resolv.conf"
> +          "-/etc/nsswitch.conf"
> +          "-/etc/hosts"
> +          "-/etc/localtime"
> +        ];

Good point, I changed the tests to also check that.
