From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Tue, 12 Apr 2022 20:36:42 +0000
Message-ID: <168199.rc848848198@nixpkgs.nixlore.dev>
In-Reply-To: <168199.rc848449085@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev> <168199.rc848449085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#discussion_r848848198
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix b/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix
> @@ -0,0 +1,25 @@
> [...]
> +# and then built:
> +#
> +#   /nix/store/n81pljbd8m0xgypm84krc2bnvqgjrfxx-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu
> +#
> +{
> +  busybox = import <nix/fetchurl.nix> {
> +    url = "http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/busybox";
> +    sha256 = "sha256-UscnfGKOZAKLkPcRtwrbT5Uj8m3Kj9jhkKp9MUc1eCY=";

The executable bit affects nix's hash, but it doesn't affect `sha256sum`'s hash.

Took me a long time to figure that one out when I did the mips64 bootstrap :)
