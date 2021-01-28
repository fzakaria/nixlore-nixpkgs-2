From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.5.2 -> 1.8.3
Date: Thu, 28 Jan 2021 12:50:10 +0000
Message-ID: <111006.rc566069138@nixpkgs.nixlore.dev>
In-Reply-To: <111006.patch.4630d6f37b5d@nixpkgs.nixlore.dev>
References: <111006@nixpkgs.nixlore.dev> <111006.patch.4630d6f37b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111006#discussion_r566069138
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -1,26 +1,49 @@
> [...]
> +, pkg-config
> +, stdenv
> +, unzip
> +, which
> +, xdelta
> +, zip
> +, zlib
> +}:

Inputs are typically sorted first by group: general use in derivation (`stdenv`, `lib`, fetchers, etc.), `nativeBuildInputs`, `buildInputs`, and then `checkInputs`. Then the inputs are sorted alphabetically per group.

I don't think it is a blocker, but IMO it's preferable to keep that order.
