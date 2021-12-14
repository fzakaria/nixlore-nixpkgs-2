From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 14 Dec 2021 17:55:08 +0000
Message-ID: <140669.rc768911989@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.5d7d31edfbb6@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.5d7d31edfbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r768911989
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers-next/container-profile.nix b/nixos/modules/virtualisation/containers-next/container-profile.nix
> @@ -0,0 +1,44 @@
> [...]
> +      useNetworkd = true;
> +    };
> +    systemd.network.networks."20-host0" = {
> +      matchConfig = {
> +        Virtualization = "container";
> +        Name = "host0";
> +      };
> +      linkConfig.RequiredForOnline = "no";

I think this line is the reason you need the hack above to disable `systemd-networkd-wait-online.service`. `host0` is effectively providing the upstream connectivity and should therefore be required for the network to be considered online, right?

Not sure though why `systemd-networkd-wait-online.service` just waits if there is no interface to wait for.
