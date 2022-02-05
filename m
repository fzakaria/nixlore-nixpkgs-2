From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cfssl: use systemd StateDirectory to provision the data directory
Date: Sat, 05 Feb 2022 10:18:01 +0000
Message-ID: <158167.rc800043000@nixpkgs.nixlore.dev>
In-Reply-To: <158167.patch.2d055bb37a6c@nixpkgs.nixlore.dev>
References: <158167@nixpkgs.nixlore.dev> <158167.patch.2d055bb37a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158167#discussion_r800043000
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

nit:
```suggestion
        (mkIf (cfg.dataDir == opt.dataDir.default) {
          StateDirectory = baseNameOf cfg.dataDir;
```
with `opt = options.services.cfssl` in the toplevel let.
