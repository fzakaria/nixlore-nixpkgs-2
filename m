From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: 2.2.20 -> 2.2.21
Date: Wed, 29 Jul 2020 19:23:52 +0000
Message-ID: <93976.rc462533364@nixpkgs.nixlore.dev>
In-Reply-To: <93976.rc460993862@nixpkgs.nixlore.dev>
References: <93976@nixpkgs.nixlore.dev> <93976.rc460993862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93976#discussion_r462533364
X-GitHub-Login: srhb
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

I don't understand your `replace-literal` solution, feel free to elaborate. With this patch and version of gnupg (with your upstream ~sources~ changes, @wamserma) the build is entirely deterministic based solely on the dates of the upstream sources, since our modification in `postPatch` etc. no longer influences the `SOURCE_DATE_EPOCH` the build is modified to take into account.

Unless someone @jtojnar insists on autoreconf'ing this to avoid the `sed`'ing, I will merge this tomorrow. :)
