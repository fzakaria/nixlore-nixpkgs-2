From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: fix nixos tests on aarch64
Date: Wed, 27 Apr 2022 15:54:12 +0000
Message-ID: <170507.rc859969108@nixpkgs.nixlore.dev>
In-Reply-To: <170507.patch.b779b46dd2f0@nixpkgs.nixlore.dev>
References: <170507@nixpkgs.nixlore.dev> <170507.patch.b779b46dd2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170507#discussion_r859969108
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
> @@ -6,16 +6,47 @@ let
> [...]
> +
> +  alpine-rootfs = {
> +    x86_64-linux = pkgs.fetchurl {
> +      url = "https://tarballs.nixos.org/alpine/3.12/rootfs.tar.xz";
> +      hash = "sha256-Tba9sSoaiMtQLY45u7p5DMqXTSDgs/763L/SQp0bkCA=";
> +    };
> +    aarch64-linux = pkgs.fetchurl {
> +      url = "https://dl-cdn.alpinelinux.org/alpine/v3.15/releases/aarch64/alpine-minirootfs-3.15.4-aarch64.tar.gz";

When I was introducing this test, [it was suggested](https://github.com/NixOS/nixpkgs/pull/97550#issuecomment-689653841) that we upload the image at tarballs.nixos.org instead, as to not rely on someone else's servers for our tests.

@AmineChikhaoui can you upload that image to tarballs.nixos.org? 🙂
