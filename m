From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: split runtime dependencies of static builds into a separate output
Date: Fri, 22 Jul 2022 15:30:42 +0000
Message-ID: <182444.rc927766598@nixpkgs.nixlore.dev>
In-Reply-To: <182444.patch.5349a34f7955@nixpkgs.nixlore.dev>
References: <182444@nixpkgs.nixlore.dev> <182444.patch.5349a34f7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182444#discussion_r927766598
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -102,7 +114,17 @@ let
> [...]
> +         "--openssldir=etc/ssl"
> +       else
> +         # Separate the OPENSSLDIR into its own output, as its path will be
> +         # compiled into 'libcrypto.a'. This makes it a runtime dependency of
> +         # any package that statically links openssl, so we want to keep that
> +         # output minimal. We need to prepend '/.' to the path in order to make
> +         # it appear absolute before variable expansion, the 'prefix' would be
> +         # prepended to it otherwise.

I think this text belongs to definition of the `outputs` attribute, where the "etc" output is first declared. This place is just an implementation detail.
