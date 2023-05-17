From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Wed, 17 May 2023 14:41:44 +0000
Message-ID: <231502.rc1196632056@nixpkgs.nixlore.dev>
In-Reply-To: <231502@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#discussion_r1196632056
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23144,6 +23144,7 @@ with pkgs;
>    openldap = callPackage ../development/libraries/openldap {
>      openssl = openssl_legacy;
>    };
> +  openldap-libxcrypt-legacy = openldap.override { libxcrypt = libxcrypt-legacy; };

Please move this as as passthru of the portunus package, this makes only sense for this specific application, not in the top-level, we do not want other consumers.
