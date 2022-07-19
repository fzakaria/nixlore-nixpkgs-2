From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-hardware-analyzer: fix build with python 3.10
Date: Tue, 19 Jul 2022 19:22:19 +0000
Message-ID: <182062.rc924879349@nixpkgs.nixlore.dev>
In-Reply-To: <182062.patch.7519d550fabd@nixpkgs.nixlore.dev>
References: <182062@nixpkgs.nixlore.dev> <182062.patch.7519d550fabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182062#discussion_r924879349
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
> @@ -13,6 +13,18 @@ stdenv.mkDerivation rec {
> [...]
>    };
> +
> +  patches = [
> +    (fetchpatch {
> +      # Fix build with python 3.10
> +      # https://github.com/emsec/hal/pull/463
> +      name = "hal-fix-python-3.10.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/emsec/hal/pull/463.patch";

For merged PRs we tend to prefer the merged commit. In this case that would be https://github.com/emsec/hal/commit/f695f55cb2209676ef76366185b7c419417fbbc9.patch

This is because PRs are technically mutable in a way that commit ids aren't.
