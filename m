From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade perforce packages: p4, p4v
Date: Wed, 24 Nov 2021 23:16:58 +0000
Message-ID: <110168.rc756475336@nixpkgs.nixlore.dev>
In-Reply-To: <110168.patch.161313006337@nixpkgs.nixlore.dev>
References: <110168@nixpkgs.nixlore.dev> <110168.patch.161313006337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110168#discussion_r756475336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
> @@ -1,12 +1,38 @@
> [...]
> +  # suspect it was meant to work with a version of Qt where openssl is
> +  # statically linked or some other library is used.
> +  crypto-hack = writeText "crypto-hack.c" ''
> +      #include <stddef.h>
> +      int CRYPTO_set_mem_functions(
> +            void *(*m)(size_t, const char *, int),
> +            void *(*r)(void *, size_t, const char *, int),
> +            void (*f)(void *, const char *, int)) { return 1; }

I don't feel comfortable merging this with this patch. I don't know if it breaks crypto or not.
