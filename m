From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo: move cert info to fetch-cargo-tarball
Date: Tue, 31 Jan 2023 06:52:42 +0000
Message-ID: <210366.rc1091518149@nixpkgs.nixlore.dev>
In-Reply-To: <210366.rc1091326308@nixpkgs.nixlore.dev>
References: <210366@nixpkgs.nixlore.dev> <210366.rc1091326308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210366#discussion_r1091518149
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -73,6 +73,10 @@ in stdenv.mkDerivation ({
>  
>      ${cargoUpdateHook}
>  
> +    # Override the `http.cainfo` option usually specified in `.cargo/config`.
> +    export CARGO_HTTP_CAINFO=${cacert}/etc/ssl/certs/ca-bundle.crt
> +    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt

Good catch, thanks!
