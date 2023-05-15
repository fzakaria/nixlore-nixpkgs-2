From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Mon, 15 May 2023 08:48:14 +0000
Message-ID: <231502.rc1193529176@nixpkgs.nixlore.dev>
In-Reply-To: <231502.rc1193225478@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev> <231502.rc1193225478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#discussion_r1193529176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23144,6 +23144,7 @@ with pkgs;
>    openldap = callPackage ../development/libraries/openldap {
>      openssl = openssl_legacy;
>    };
> +  openldap-libxcrypt-legacy = openldap.override { libxcrypt = libxcrypt-legacy; };

That's also not done for libxcrypt-legacy and the package is only here because otherwise it won't get cached.

This needs to go into 23.05 otherwise the portunus and the slapd it starts just crash loop without a proper indication what is wrong.
