From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 16:44:21 +0000
Message-ID: <120009.rc617714837@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617113029@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617113029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617714837
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +, boolean-py
> +, license-expression
> +, extractcode-7z
> +, extractcode-libarchive
> +, typecode-libmagic
> +}:
> +let
> +  bitarray' = bitarray.overridePythonAttrs ({ ... }: rec {

@dotlambda So, are you saying this is fine as-is? Or that I'd need to make a new `bitarray_0_9` package (without it being an override)? (I'm unsure if this will ever be used as a library, but it has a way to be imported so I'm going to assume "yes" in some scenarios.)

EDIT: Naming scheme was inspired by seeing it done like this in `python3.pkgs.angr` -- it has a `unicorn'`.
