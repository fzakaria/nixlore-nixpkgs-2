From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Tue, 10 Jan 2023 12:59:58 +0000
Message-ID: <203938.rc1065756264@nixpkgs.nixlore.dev>
In-Reply-To: <203938.patch.571780384a43@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.patch.571780384a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1065756264
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -78,345 +72,354 @@ in
> [...]
> +                type = types.listOf types.str;
> +                default = ["1.1.1.1"];
> +                description = lib.mdDoc ''
> +                  List of nameservers to pass to Tailscale clients.
> +                '';
> +              };
> +
> +              override_local_dns = mkOption {

Any particular reason we're setting this to false when upstream defaults to true? This seems to break MagicDNS by default (which may or may not be an upstream bug).
