From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 23:06:38 +0000
Message-ID: <148186.rc761532259@nixpkgs.nixlore.dev>
In-Reply-To: <148186.patch.a5f07c52e301@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.patch.a5f07c52e301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761532259
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/make-image.nix b/nixos/modules/virtualisation/make-image.nix
> @@ -0,0 +1,81 @@
> [...]
> +          Initial NixOS configuration file to be copied to <literal>/etc/nixos/configuration.nix</literal> on the produced disk image.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = {
> +    makeDiskImage.${cfg.format} = import ../../lib/make-disk-image.nix {

An option `makeDiskImage.<name>` does not exist. You'd have to declare such an option first, but I don't think it needs an attribute per format.

`virtualisation.image.file` seems like a good option name.

The benefit of `system.build.*` is that it's basically untyped. The downside is that it's basically untyped.
