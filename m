From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: add python dependencies to buildInputs
Date: Thu, 03 Jun 2021 12:22:08 +0000
Message-ID: <125105.rc644745496@nixpkgs.nixlore.dev>
In-Reply-To: <125105.rc644690235@nixpkgs.nixlore.dev>
References: <125105@nixpkgs.nixlore.dev> <125105.rc644690235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125105#discussion_r644745496
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -91,10 +91,10 @@ stdenv.mkDerivation rec {
>      libtasn1
>      tdb
>    ] ++ optionals stdenv.isLinux [ liburing systemd ]
> -    ++ optional enableLDAP openldap
> +    ++ optional enableLDAP [ openldap.dev python3Packages.markdown ]

Thanks, fixed.
