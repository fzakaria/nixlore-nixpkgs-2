From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 13:54:47 +0000
Message-ID: <247118.rc1544544531@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1544456853@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1544456853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1544544531
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/coturn.nix b/nixos/modules/services/networking/netbird/coturn.nix
> @@ -0,0 +1,166 @@
> [...]
> +          ${getExe pkgs.replace-secret} @password@ ${cfg.passwordFile} /run/coturn/turnserver.cfg
> +        '';
> +      };
> +
> +      networking.firewall = {
> +        allowedUDPPorts = [
> +          cfg.port
> +          (cfg.port + 1)

The turn rfcs say that by default there are alternative listening ports on the port + 1, I guess we should use the ports defined in the coturn config instead
