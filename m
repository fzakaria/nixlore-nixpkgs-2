From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: 6.17.0 -> 6.19.1
Date: Tue, 30 May 2023 14:59:00 +0000
Message-ID: <235002.rc1210416665@nixpkgs.nixlore.dev>
In-Reply-To: <235002.patch.bc7c676b07c2@nixpkgs.nixlore.dev>
References: <235002@nixpkgs.nixlore.dev> <235002.patch.bc7c676b07c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235002#discussion_r1210416665
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/podofo/0.10.x.nix b/pkgs/development/libraries/podofo/0.10.x.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libxml2
> +    lua5
> +    openssl
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DPODOFO_BUILD_STATIC=OFF"

This should be controlled by `stdenv.hostPlatform.isStatic`
