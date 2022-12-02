From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Fri, 02 Dec 2022 23:48:11 +0000
Message-ID: <203938.rc1038630941@nixpkgs.nixlore.dev>
In-Reply-To: <203938.patch.571780384a43@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.patch.571780384a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1038630941
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -78,337 +72,328 @@ in
> [...]
> +              nameservers = mkOption {
> +                type = types.listOf types.str;
> +                default = [ "1.1.1.1" ];
> +                description = lib.mdDoc ''
> +                  List of nameservers to pass to Tailscale clients.
> +                '';
> +              };
> +

```suggestion

              override_local_dns = mkOption {
                type = types.bool;
                default = false;
                description = lib.mdDoc ''
                  Whether to use [Override local DNS](https://tailscale.com/kb/1054/dns/).
                '';
                example = true;
              };

```
