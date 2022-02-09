From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 09 Feb 2022 11:43:32 +0000
Message-ID: <119942.rc802573811@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc801057258@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc801057258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r802573811
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -9,8 +9,72 @@ let
> [...]
> +  makeDerivationExtensibleConst = mkDerivationSimple: attrs:
> +    mkDerivationSimple
> +      (f0:
> +        let
> +          f = self: super:
> +            let x = f0 super;
> +            in
> +              if builtins.isFunction x

Same as https://github.com/NixOS/nixpkgs/pull/119942#discussion_r802573480
