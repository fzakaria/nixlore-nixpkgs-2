From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: Fix deps
Date: Fri, 27 Oct 2023 09:30:42 +0000
Message-ID: <239085.rc1374315795@nixpkgs.nixlore.dev>
In-Reply-To: <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
References: <239085@nixpkgs.nixlore.dev> <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239085#discussion_r1374315795
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
> @@ -33,18 +40,25 @@ stdenv.mkDerivation rec {
> [...]
> +        findutils
> +        gawk
> +        gnugrep
> +        gnused
>          openssl
> +        procps
> +        sysctl
> +        which

[elfutils](https://search.nixos.org/packages?channel=23.05&show=elfutils&from=0&size=50&sort=relevance&type=packages&query=eu-readelf) seems to be missing.

There is a hidden command `checksec --debug_report` to check for the needed runtime dependencies. Might be a good idea to add this as a test.
