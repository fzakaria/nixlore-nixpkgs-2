From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 18 Apr 2024 12:02:22 +0000
Message-ID: <247118.rc1570591438@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1570591438
X-GitHub-Login: RaitoBezarius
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

What if you made `coturn.service` a dependency on the `acme-something-something` ? Is there a reason not to do so?
