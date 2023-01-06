From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 4.0.0 -> 4.2.0 & lensfun: 0.3.95 -> 0.3.3
Date: Fri, 06 Jan 2023 01:29:35 +0000
Message-ID: <208961.rc1063025771@nixpkgs.nixlore.dev>
In-Reply-To: <208961.rc1061973436@nixpkgs.nixlore.dev>
References: <208961@nixpkgs.nixlore.dev> <208961.rc1061973436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208961#discussion_r1063025771
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -21,17 +21,23 @@ stdenv.mkDerivation {
> [...]
> +    mkdir -p data/db
> +    tar xvf $TMPDIR/db/version_1.tar -C data/db
> +    date +%s > data/db/timestamp.txt
>    '';
>  
>    nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [ glib zlib libpng ];
> +  buildInputs = [ glib zlib libpng python3 python3.pkgs.lxml ];

Done, thanks.
