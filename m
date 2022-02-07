From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 07 Feb 2022 21:04:58 +0000
Message-ID: <119942.rc801057078@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r801057078
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -9,8 +9,72 @@ let
> [...]
> +                # We want to introduce self. We follow the convention of overlays:
> +                #   overrideAttrs (self: super: {})
> +                # Which means the first parameter can be either self or super.
> +                # This is surprising, but far better than the confusion that would
> +                # arise from flipping an overlay's parameters in some cases.
> +                let x = f0 super;
> +                in
> +                  if builtins.isFunction x

This should probably be `lib.isFunction` too, so functors work.
