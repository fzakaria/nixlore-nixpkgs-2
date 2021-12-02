From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 20:38:15 +0000
Message-ID: <148186.rc761447841@nixpkgs.nixlore.dev>
In-Reply-To: <148186.r821995352@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.r821995352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761447841
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,57 @@
> [...]
> +    };
> +  };
> +
> +  config = {
> +    system.build.qcow = import ../../lib/make-disk-image.nix {
> +      inherit lib config pkgs;
> +      name = "qcow-image";
> +      format = "qcow2";

This is actually an arbitrary choice and another choice would not fit the `qcow` option names.
The module should be generalized somehow. Can be done in a couple of ways:

a. Rename `virtualisation.qcow` to something like `virtualisation.diskImage` and make the type configurable with a `qcow2` default.
b. Alternatively, you could extract a submodule from this and add it add the options `virtualisation.image.qcow`, `virtualisation.image.raw`, etc. This shifts the complexity to the implementation, disproportionally. It is also arbitrary in a new way: why can we have multiple image formats simultaneously for the same config, but no differing sizes, partition tables, etc.
c. Yet another alternative is to use a submodule in `attrsOf` so the user can create multiple images from the same config simultaneously. While this is almost precisely as powerful as calling `make-disk-image.nix` yourself, it is hardly more convenient.

I'd go with (a) for its simplicity.
