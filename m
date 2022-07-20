From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-hardware-analyzer: fix build with python 3.10
Date: Wed, 20 Jul 2022 00:30:58 +0000
Message-ID: <182062.rc925061413@nixpkgs.nixlore.dev>
In-Reply-To: <182062.rc924879349@nixpkgs.nixlore.dev>
References: <182062@nixpkgs.nixlore.dev> <182062.rc924879349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182062#discussion_r925061413
X-GitHub-Login: jiegec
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

Thanks! Fixed below.
