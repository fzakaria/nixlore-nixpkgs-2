From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: Add cargo hashes for Python 3.6/3.7/3.9 support
Date: Sat, 23 Jan 2021 11:38:34 +0000
Message-ID: <109039.rc563128061@nixpkgs.nixlore.dev>
In-Reply-To: <109039.rc556300352@nixpkgs.nixlore.dev>
References: <109039@nixpkgs.nixlore.dev> <109039.rc556300352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109039#discussion_r563128061
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasmer/default.nix b/pkgs/development/python-modules/wasmer/default.nix
> @@ -20,7 +20,12 @@ let
>        sha256 = "0302lcfjlw7nz18nf86z6swhhpp1qnpwcsm2fj4avl22rsv0h78j";
>      };
>  
> -    cargoSha256 = "0d83dniijjq8rc4fcwj6ja5x4hxh187afnqfd8c9fzb8nx909a0v";
> +    cargoSha256 = {

The problem is that the Python version is used in the `name` attribute of the Rust derivation. `name` is used as part of the vendor directory and tarball. So, if the Python version is part of the name, the vendored tarball changes for every Python version.

(Cargo vendoring itself is reproducible modulo formatting changes in the metadata, which we normalize.)

A fix for this issue in the `wasmer` Python derivation is in #110580.
