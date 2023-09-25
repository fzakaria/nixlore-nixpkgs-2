From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mold: 2.1.0 -> 2.2.0 + refactor
Date: Mon, 25 Sep 2023 10:55:23 +0000
Message-ID: <257084.rc1335723443@nixpkgs.nixlore.dev>
In-Reply-To: <257084.rc1335317542@nixpkgs.nixlore.dev>
References: <257084@nixpkgs.nixlore.dev> <257084.rc1335317542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257084#discussion_r1335723443
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -1,25 +1,25 @@
> [...]
> +, testers
> +
>  , cmake
>  , mimalloc
> +, mold
>  , ninja
> -, openssl
>  , zlib

Thanks for bringing this to my attention.

I prefer using `nixpkgs`'s ones exactly for the reasons you've stated. I've added a commit that adds system shared libraries where possible. The intent to use the system libraries should now be clear to others due to the amount of libraries in `buildInputs` and due to the flags in `cmakeFlags`.

Note that the C implementation of the [BLAKE3](https://github.com/BLAKE3-team/BLAKE3) library is not packaged in Nixpkgs yet, only the [binary](https://github.com/NixOS/nixpkgs/blob/99ff0167add0a7416d5d9b0cf8f9dbf83092e8c6/pkgs/tools/security/b3sum/default.nix) is.

Also, I haven't touched the static libraries that `mold` uses ([`rustc-demangle`](https://github.com/NixOS/nixpkgs/blob/99ff0167add0a7416d5d9b0cf8f9dbf83092e8c6/pkgs/development/libraries/rustc-demangle/default.nix) and [`xxHash`](https://github.com/NixOS/nixpkgs/blob/99ff0167add0a7416d5d9b0cf8f9dbf83092e8c6/pkgs/development/libraries/xxHash/default.nix)). Those could be replaced as well, although I don't think they have security issues.
