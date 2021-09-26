From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 26 Sep 2021 22:42:19 +0000
Message-ID: <119942.rc716273420@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r716273420
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -9,8 +9,65 @@ let
> [...]
> +  makeOverlayable = mkDerivationSimple: # TODO(@robert): turn mkDerivationSimple into let binding.
> +    fnOrAttrs:
> +      if builtins.isFunction fnOrAttrs
> +      then makeDerivationExtensible mkDerivationSimple fnOrAttrs
> +      else makeDerivationExtensible0 mkDerivationSimple fnOrAttrs;
> +
> +  # Based off lib.makeExtensible, with modifications:
> +  makeDerivationExtensible = mkDerivationSimple: rattrs:

The `mkDerivationSimple` parameter will become a let binding reference, but that (simple) refactoring creates a huge reindentation diff, so I'll do it afterwards.
