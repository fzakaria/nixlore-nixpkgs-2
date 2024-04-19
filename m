From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 19 Apr 2024 20:22:11 +0000
Message-ID: <247118.rc1572911743@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1570591438@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1570591438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1572911743
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/coturn.nix b/nixos/modules/services/networking/netbird/coturn.nix
> @@ -0,0 +1,160 @@
> [...]
> +        // (optionalAttrs cfg.useAcmeCertificates {
> +          serviceConfig.LoadCredential = [
> +            "cert.pem:${dir}/fullchain.pem"
> +            "pkey.pem:${dir}/key.pem"
> +          ];
> +        });
> +
> +      security.acme.certs.${cfg.domain}.postRun = optionalString cfg.useAcmeCertificates "systemctl restart coturn.service";

As discussed in another channel, the fact that acme-thing.service is a (non-persistent) oneshot unit makes it quite complicated to do, one could use conflicts and onuccess to swap units but it is simpler for now to use `postRun`
