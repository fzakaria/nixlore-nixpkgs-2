From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: 2.2.20 -> 2.2.21
Date: Mon, 27 Jul 2020 15:56:17 +0000
Message-ID: <93976.rc460994694@nixpkgs.nixlore.dev>
In-Reply-To: <93976.rc460993862@nixpkgs.nixlore.dev>
References: <93976@nixpkgs.nixlore.dev> <93976.rc460993862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93976#discussion_r460994694
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -38,8 +38,10 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>    postPatch = ''
> -    sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' \
> -        configure doc/dirmngr.texi doc/gnupg.info-1
> +    sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' configure doc/dirmngr.texi doc/gnupg.info-1
> +    # Fix broken SOURCE_DATE_EPOCH usage
> +    sed -i 's/$SOURCE_DATE_EPOCH/''${SOURCE_DATE_EPOCH}/' doc/Makefile.am
> +    sed -i 's/$SOURCE_DATE_EPOCH/''${SOURCE_DATE_EPOCH}/' doc/Makefile.in

Also would not patch like https://salsa.debian.org/debian/gnupg2/blob/debian/master/debian/patches/debian-packaging/avoid-regenerating-defsincdate-use-shipped-file.patch be nicer? It is easier to understand, and less likely to rot, IMHO.
