From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsync: Fix `enable*` options breaking build if disabled
Date: Tue, 14 Feb 2023 14:38:40 +0000
Message-ID: <152354.rc1105911135@nixpkgs.nixlore.dev>
In-Reply-To: <152354.patch.11997b6739e9@nixpkgs.nixlore.dev>
References: <152354@nixpkgs.nixlore.dev> <152354.patch.11997b6739e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152354#discussion_r1105911135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -43,7 +43,22 @@ stdenv.mkDerivation rec {
> [...]
>      "--with-included-zlib=no"
> -  ] ++ lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64) [
> +  ]
> +  ++ lib.optional (!enableACLs) "--disable-acl-support"
> +  ++ lib.optional (!enableOpenSSL) "--disable-openssl"
> +  ++ lib.optional (!enableXXHash) "--disable-xxhash"
> +  ++ lib.optional (!enableZstd) "--disable-zstd"
> +  ++ lib.optional (!enableLZ4) "--disable-lz4"

We should use lib.enableFeature here
