From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 12:33:04 +0000
Message-ID: <247118.rc1544458944@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1544458944
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/coturn.nix b/nixos/modules/services/networking/netbird/coturn.nix
> @@ -0,0 +1,166 @@
> [...]
> +    }
> +
> +    (mkIf cfg.useNginxCertificates {
> +      users.users.nginx.extraGroups = [ "turnserver" ];
> +
> +      # share certs with coturn and restart on renewal
> +      security.acme.certs.${cfg.domain} = {
> +        group = "turnserver";

I'm not quite sure this is a good idea as it will break if another service tries to do the same. I don't think we should by default change the group of the cert.
The best solution would be to use systemd credential files but this would need changes in the coturn module.
For now I would leave the certificate handling to end users and not touch this.
