From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esdm: 0.6.0 -> 1.0.0
Date: Mon, 09 Oct 2023 09:50:26 +0000
Message-ID: <259945.rc1350086411@nixpkgs.nixlore.dev>
In-Reply-To: <259945.patch.f5826919bcea@nixpkgs.nixlore.dev>
References: <259945@nixpkgs.nixlore.dev> <259945.patch.f5826919bcea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259945#discussion_r1350086411
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -9,67 +9,109 @@
> [...]
> +, hashSha512 ? false # set the conditioning hash: SHA2-512
> +, hashSha3_512 ? true # set the conditioning hash: SHA3-512
> +, openSSLRandProvider ? true # build ESDM provider for OpenSSL 3.x
> +, botanRng ? true # build ESDM class for Botan 3.x
> +
> +# client-related options (handle with care, consult source code and meson options)
> +# leave as is if in doubt
> +, connectTimeoutExponent ? 28 # (1 << EXPONENT nanoseconds)

It is not obvious why these are "sensible" defaults. It would be nicer if this can be left to a default picked by the application.
