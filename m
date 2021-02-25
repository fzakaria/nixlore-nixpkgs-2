From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Thu, 25 Feb 2021 16:17:43 +0000
Message-ID: <111518.rc582969533@nixpkgs.nixlore.dev>
In-Reply-To: <111518.rc573376099@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.rc573376099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r582969533
X-GitHub-Login: Jaculabilis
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

Yes, we did not use the upstream-provided units as a basis. We probably should. Let me fix that.
