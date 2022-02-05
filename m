From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cfssl: use systemd StateDirectory to provision the data directory
Date: Sat, 05 Feb 2022 11:58:25 +0000
Message-ID: <158167.rc800050682@nixpkgs.nixlore.dev>
In-Reply-To: <158167.rc800043000@nixpkgs.nixlore.dev>
References: <158167@nixpkgs.nixlore.dev> <158167.rc800043000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158167#discussion_r800050682
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
> @@ -164,41 +172,46 @@ in {
> [...]
> +              (opt "mutual-tls-client-cert" mutualTlsClientCert)
> +              (opt "tls-remote-ca" tlsRemoteCa)
> +              (opt "db-config" dbConfig)
> +              (opt "loglevel" (toString logLevel))
> +            ];
> +        }
> +        (mkIf (cfg.dataDir == "/var/lib/cfssl") {
> +          StateDirectory =  "cfssl";

anything that avoid duplicating the path and uses a common definition instead is good here imo. `cfg.dataDir == options.services.cfssl.dataDir.default` is also fine, at least that attrpath is checked while the string itself isn't :) or even binding the path in the toplevel let and using it for default and for the comparison.
