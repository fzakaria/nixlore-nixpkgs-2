From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Wed, 06 Apr 2022 02:32:06 +0000
Message-ID: <166894.rc843407692@nixpkgs.nixlore.dev>
In-Reply-To: <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r843407692
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,84 @@
> [...]
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
> +        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK AF_XDP";
> +        SystemCallArchitectures = "native";
> +        LockPersonality = true;
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        PrivateUsers = true;

just did a final check and compared this service to the pomerium service definition (since apparently pomerium uses envoy internally), found this:
https://github.com/NixOS/nixpkgs/blob/bc4b9eef3ce3d5a90d8693e8367c9cbfc9fc1e13/nixos/modules/services/web-servers/pomerium.nix#L83
so it seems `PrivateUsers` has to go. looks very nice apart from that :)
