From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: fix cross
Date: Sat, 09 Sep 2023 14:19:38 +0000
Message-ID: <225111.rc1320576123@nixpkgs.nixlore.dev>
In-Reply-To: <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
References: <225111@nixpkgs.nixlore.dev> <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225111#discussion_r1320576123
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -49,12 +69,20 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace bindings/Makefile.local \
>        --replace 'CFLAGS="$(CFLAGS) -pipe -fno-plt -fPIC"' ""
> +    substituteInPlace configure \
> +      --replace 'pkg-config' "${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config"
> +    substituteInPlace configure \
> +      --replace './_check_x509_validity' 'true'
> +    substituteInPlace configure \
> +      --replace './_check_session_keys' 'true'

Nit: You can do it all in a single `substituteInPlace` command.
