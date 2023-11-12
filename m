From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 12 Nov 2023 15:25:47 +0000
Message-ID: <260006.rc1390432359@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1382662090@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1382662090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1390432359
X-GitHub-Login: aanderse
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

> With this variant option, the Direct TLS connection does not work.

does that work in the current module? is this a regression or you're saying you want a new feature?


> And developers generally recommend importing certificates into `/etc/prosody/certs`.
> Creating symlinks to the certificates in `/etc/prosody/certs` will probably work.

if you put certs in `/etc/prosody/certs` then you don't need to specify an absolute path - but since we specify an absolute path anyways we don't need to do this.
