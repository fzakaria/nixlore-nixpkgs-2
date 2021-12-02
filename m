From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade perforce packages: p4, p4v
Date: Thu, 02 Dec 2021 04:34:04 +0000
Message-ID: <110168.rc760755686@nixpkgs.nixlore.dev>
In-Reply-To: <110168.rc756475336@nixpkgs.nixlore.dev>
References: <110168@nixpkgs.nixlore.dev> <110168.rc756475336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110168#discussion_r760755686
X-GitHub-Login: corngood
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

I tested latest with this hack disabled, and it still fails.  The error you get is:

```
Connect to server failed; check $P4PORT.
Programming error: CRYPTO_set_mem_functions(): Could not set OpenSSL allocation functions.
```
