From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Sun, 02 Aug 2020 04:41:24 +0000
Message-ID: <94291.rc464030749@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc464018719@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc464018719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464030749
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -162,6 +162,26 @@ in
> [...]
> +        };
> +      };
> +
> +      ssh = {
> +        enable = mkOption {
> +          type = types.bool;
> +          default = true;
> +          description = "Enable SSH feature.";

No use external SSH server, option need to correct seeting and works with NAT - example - `sshPort` changed dislayed port to 2222, and on the router configuring dnat 2222 -> 22.
