From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 12:08:30 +0000
Message-ID: <140669.rc778032839@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc768911989@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc768911989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778032839
X-GitHub-Login: Ma27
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

That has worked, thanks!
