From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 12 Apr 2024 12:41:26 +0000
Message-ID: <247118.rc1562497223@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1544458944@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1544458944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1562497223
X-GitHub-Login: Tom-Hubrecht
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

I did it with `LoadCredential` instead of changing the group, the change to the coturn module is the same as for the `passwordFile`, so it was straightforward
