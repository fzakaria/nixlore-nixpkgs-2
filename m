From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Tue, 15 Jun 2021 02:51:49 +0000
Message-ID: <126785.rc651409486@nixpkgs.nixlore.dev>
In-Reply-To: <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev> <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#discussion_r651409486
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ucarp.nix b/nixos/modules/services/networking/ucarp.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +    advSkew = mkOption {
> +      type = types.ints.unsigned;
> +      description = "Advertisement skew in seconds";
> +      default = 0;
> +    };
> +
> +    upscript = mkOption {

You might consider making this `type` a `path` and then using `writeShellScript` (or something like that) in the `example`. Even if you don't drink enough nix kool-aid to buy into "`/bin/sh` is impure and impure is bad" argument this module is going to be part of nixpkgs and should probably promote these ideals.
