From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 20:21:08 +0000
Message-ID: <155426.rc949560552@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949539613@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949539613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949560552
X-GitHub-Login: lilyinstarlight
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

Linode requires images to be gzipped specifically: https://www.linode.com/docs/products/tools/images/guides/upload-an-image/#requirements-and-considerations
