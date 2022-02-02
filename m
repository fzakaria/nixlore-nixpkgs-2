From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Wed, 02 Feb 2022 14:01:58 +0000
Message-ID: <156565.rc797635992@nixpkgs.nixlore.dev>
In-Reply-To: <156565.rc797520310@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.rc797520310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r797635992
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +  libsecp256k1_name =
> +    if stdenv.isLinux then "libsecp256k1.so.0"
> +    else if stdenv.isDarwin then "libsecp256k1.0.dylib"
> +    else "libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  libzbar_name =
> +    if stdenv.isLinux then "libzbar.so.0"

Electrum-LTC seems to using the same hack: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/electrum/ltc.nix#L30-L32
