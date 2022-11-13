From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer-prolog: 0.9.0 -> 0.9.1
Date: Sun, 13 Nov 2022 22:09:07 +0000
Message-ID: <201054.rc1020971673@nixpkgs.nixlore.dev>
In-Reply-To: <201054.rc1020969822@nixpkgs.nixlore.dev>
References: <201054@nixpkgs.nixlore.dev> <201054.rc1020969822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201054#discussion_r1020971673
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scryer-prolog/cargo.patch b/pkgs/development/compilers/scryer-prolog/cargo.patch
> @@ -1,66 +1,24 @@
> [...]
>  --- a/Cargo.toml
>  +++ b/Cargo.toml
> -@@ -55,7 +55,7 @@ ring = "0.16.13"
> - ripemd160 = "0.8.0"
> - sha3 = "0.8.2"
> - blake2 = "0.8.1"
> --openssl = { version = "0.10.29", features = ["vendored"] }
> -+openssl = { version = "0.10.29" }

This is a diff of a patch file so it adds a layer of complexity, this view of the patch is what was being used with 0.9.0. But the changes to OpenSSL are being removed here as it's no longer in the Cargo.toml. The patch is still needed to use the system built libraries for gmp, mpc, and mpfr.
