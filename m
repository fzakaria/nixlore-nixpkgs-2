From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cfssl: use systemd StateDirectory to provision the data directory
Date: Sat, 05 Feb 2022 12:17:55 +0000
Message-ID: <158167.rc800052153@nixpkgs.nixlore.dev>
In-Reply-To: <158167.rc800043000@nixpkgs.nixlore.dev>
References: <158167@nixpkgs.nixlore.dev> <158167.rc800043000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158167#discussion_r800052153
X-GitHub-Login: aanderse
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

Sorry if it wasn't clear - this is what I meant. Thanks for review, I'll fix this up today.
