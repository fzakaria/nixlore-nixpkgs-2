From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 09 Feb 2022 11:43:28 +0000
Message-ID: <119942.rc802573766@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc801057078@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc801057078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r802573766
X-GitHub-Login: roberth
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

Same as https://github.com/NixOS/nixpkgs/pull/119942#discussion_r802573480
