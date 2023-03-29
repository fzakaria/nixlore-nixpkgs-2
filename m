From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman, podman: switch to `netavark` network stack
Date: Wed, 29 Mar 2023 22:33:39 +0000
Message-ID: <199965.rc1152551661@nixpkgs.nixlore.dev>
In-Reply-To: <199965.patch.6859de6992d3@nixpkgs.nixlore.dev>
References: <199965@nixpkgs.nixlore.dev> <199965.patch.6859de6992d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199965#discussion_r1152551661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -164,11 +152,26 @@ in
> [...]
> +          id = "0000000000000000000000000000000000000000000000000000000000000000";
> +          internal = false;
> +          ipam_options = { driver = "host-local"; };
> +          ipv6_enabled = false;
> +          name = "podman";
> +          network_interface = "podman0";
> +          subnets = [{ gateway = "10.88.0.1"; subnet = "10.88.0.0/16"; }];
> +        } // cfg.defaultNetwork.settings);

Does this even has an effect? Wouldn't the conditional in line 156 deactivate the entire file?
