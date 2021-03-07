From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange, taler-merchant: init at 0.8.1, 0.8.0
Date: Sun, 07 Mar 2021 01:05:49 +0000
Message-ID: <115292.rc588953745@nixpkgs.nixlore.dev>
In-Reply-To: <115292.patch.28ed56cda2d3@nixpkgs.nixlore.dev>
References: <115292@nixpkgs.nixlore.dev> <115292.patch.28ed56cda2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115292#discussion_r588953745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/gnunet/default.nix b/pkgs/applications/networking/p2p/gnunet/default.nix
> @@ -19,7 +21,7 @@ stdenv.mkDerivation rec {
>      adns curl gmp gnutls libextractor libgcrypt libgnurl libidn
>      libmicrohttpd libunistring libxml2 ncurses gettext libsodium
>      sqlite zlib libpulseaudio libopus libogg jansson
> -  ];
> +  ] ++ lib.optional (postgresqlSupport) postgresql;

```suggestion
  ] ++ lib.optional postgresqlSupport postgresql;
```
