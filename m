From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esdm: 0.6.0 -> 1.0.0
Date: Mon, 09 Oct 2023 10:26:51 +0000
Message-ID: <259945.rc1350123827@nixpkgs.nixlore.dev>
In-Reply-To: <259945.rc1350086411@nixpkgs.nixlore.dev>
References: <259945@nixpkgs.nixlore.dev> <259945.rc1350086411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259945#discussion_r1350123827
X-GitHub-Login: thillux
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

This is the default of the application, just exposed to be changed. I typically set 22, when I use ESDM, which boils down to a retry every 4ms.
