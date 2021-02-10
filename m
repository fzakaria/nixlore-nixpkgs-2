From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Wed, 10 Feb 2021 01:29:03 +0000
Message-ID: <111518.rc573376099@nixpkgs.nixlore.dev>
In-Reply-To: <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r573376099
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +      # The service needs to launch as root to access the tun device, if it's enabled.
> +      serviceUser = if cfg.tun.disable then "nebula" else "root";
> +      serviceGroup = if cfg.tun.disable then "nebula" else "root";
> +
> +    in mkIf cfg.enable {
> +      # Create systemd service for Nebula.
> +      systemd.services.nebula = {

There seems to be some disagreement between your `systemd` unit and the [ones](https://github.com/slackhq/nebula/blob/master/examples/service_scripts/nebula.service) [upstream](https://github.com/slackhq/nebula/blob/master/examples/quickstart-vagrant/ansible/roles/nebula/files/systemd.nebula.service) [provides](https://github.com/slackhq/nebula/blob/master/dist/arch/nebula.service).
