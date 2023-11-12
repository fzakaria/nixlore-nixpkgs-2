From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 12 Nov 2023 15:46:48 +0000
Message-ID: <260006.rc1390435566@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1382662090@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1382662090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1390435566
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,682 @@
> [...]
> +              key = config.ssl.key;
> +              certificate = config.ssl.cert;
> +            } // config.ssl.extraOptions))
> +            (mkIf (config.useACMEHost != null) {
> +              key = "${config'.security.acme.certs.${config.useACMEHost}.directory}/key.pem";
> +              certificate = "${config'.security.acme.certs.${config.useACMEHost}.directory}/fullchain.pem";
> +            })
> +          ];

> does that work in the current module? is this a regression or you're saying you want a new feature?

The Direct TLS feature works if a single host is used and ssl certificates are specified in the global configuration.

> if you put certs in `/etc/prosody/certs` then you don't need to specify an absolute path - but since we specify an absolute path anyways we don't need to do this.

If you specify full access to certificates in the ssl block for the host, Direct TLS will stop working. Already checked.
To activate Direct TLS you will have to additionally specify parameters `c2s_direct_tls_ssl` and `s2s_direct_tls_ssl`.
Example:
```
VirtualHost "example.com"
  ssl = {
    key = "/var/lib/acme/example.com/key.pem";
    certificate = "/var/lib/acme/example.com/fullchain.pem";
  }
  c2s_direct_tls_ssl = {
    key = "/var/lib/acme/example.com/key.pem";
    certificate = "/var/lib/acme/example.com/fullchain.pem";
  }
  s2s_direct_tls_ssl = {
    key = "/var/lib/acme/example.com/key.pem";
    certificate = "/var/lib/acme/example.com/fullchain.pem";
  }
```
