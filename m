From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sun, 16 Jul 2023 18:11:08 +0000
Message-ID: <243679.rc1264723702@nixpkgs.nixlore.dev>
In-Reply-To: <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264723702
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -1,99 +1,149 @@
> [...]
> +      "--disable-meanwhile"
> +      "--disable-nm"
> +      "--disable-tcl"
> +      "--disable-gevolution"
> +    ]
> +    ++ lib.optionals withCyrus_sasl [ "--enable-cyrus-sasl=yes" ]
> +    ++ lib.optionals withGnutls ["--enable-gnutls=yes" "--enable-nss=no"]
> +    ++ lib.optionals stdenv.isDarwin ["--disable-gtkspell" "--disable-vv"];

```suggestion
    ++ lib.optionals withGnutls [ "--enable-gnutls=yes" "--enable-nss=no" ]
    ++ lib.optionals stdenv.isDarwin [ "--disable-gtkspell" "--disable-vv" ];
```
