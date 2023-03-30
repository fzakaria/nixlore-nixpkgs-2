From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman, podman: switch to `netavark` network stack
Date: Thu, 30 Mar 2023 18:22:17 +0000
Message-ID: <199965.rc1153629745@nixpkgs.nixlore.dev>
In-Reply-To: <199965.rc1152551661@nixpkgs.nixlore.dev>
References: <199965@nixpkgs.nixlore.dev> <199965.rc1152551661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199965#discussion_r1153629745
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

It started to work after a reboot. Not sure what went wrong there yesterday.
