From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 23 Dec 2021 18:20:27 +0000
Message-ID: <119942.rc774723216@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r774723216
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -9,8 +9,65 @@ let
> [...]
> +            in
> +              makeDerivationExtensible mkDerivationSimple
> +                (self: let super = rattrs self; in super // f self super))
> +          args;
> +    in public;
> +
> +  # Exactly makeDerivationExtensible (_: attrs), but specialized for performance
> +  makeDerivationExtensible0 = mkDerivationSimple: attrs:

Perhaps that name could be better in this case? What meaning does that `0` even have? It is yet another version of the function, but we aren't writing math here.
