From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsc-safenet: 10.0.37 -> 10.8.28
Date: Mon, 27 Mar 2023 16:54:05 +0000
Message-ID: <219388.rc1149546578@nixpkgs.nixlore.dev>
In-Reply-To: <219388.patch.8b5a5c29f7ed@nixpkgs.nixlore.dev>
References: <219388@nixpkgs.nixlore.dev> <219388.patch.8b5a5c29f7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219388#discussion_r1149546578
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
> @@ -41,35 +50,34 @@ stdenv.mkDerivation rec {
> [...]
> +    cp -r ./* "$out/"
> +
> +    (
> +      cd "$out/lib/" || exit
> +      for f in *.so.*.*.*; do
> +        ln -sf "$f" "''${f%.*}" || exit
> +        ln -sf "$f" "''${f%.*.*}" || exit
> +        ln -sf "$f" "''${f%.*.*.*}" || exit

It's quite complicated, please add comments to explain how it works, what is it supposed to do, etc.
