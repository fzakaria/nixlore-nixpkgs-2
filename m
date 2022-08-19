From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Fri, 19 Aug 2022 01:04:24 +0000
Message-ID: <155426.rc949712846@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949539613@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949539613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949712846
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
> @@ -0,0 +1,62 @@
> [...]
> +  config = {
> +    system.build.linodeImage = import ../../lib/make-disk-image.nix {
> +      name = "linode-image";
> +      postVM = ''
> +        ${pkgs.gzip}/bin/gzip -${toString cfg.compressionLevel} -c -- $diskImage > \
> +        $out/nixos-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.img.gz
> +        rm $diskImage
> +      '';

Added in 306d73ee68d
