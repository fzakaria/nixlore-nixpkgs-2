From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 05 Nov 2023 22:28:26 +0000
Message-ID: <260006.rc1382662090@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1382662090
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

With this variant option, the Direct TLS connection does not work.
Also need to add these lines:
```
  c2s_direct_tls_ssl = {
    key = "/var/lib/acme/example.com/key.pem";
    certificate = "/var/lib/acme/example.com/fullchain.pem";
  }
  s2s_direct_tls_ssl = {
    key = "/var/lib/acme/example.com/key.pem";
    certificate = "/var/lib/acme/example.com/fullchain.pem";
  }
```
And developers generally recommend importing certificates into `/etc/prosody/certs`.
Creating symlinks to the certificates in `/etc/prosody/certs` will probably work.
