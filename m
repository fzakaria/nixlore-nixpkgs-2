From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 25 Apr 2022 00:18:03 +0000
Message-ID: <119942.rc857196034@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc716273420@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc716273420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r857196034
X-GitHub-Login: Artturin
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

> loss of git blame.

fyi we can now add revs to `.git-blame-ignore-revs` to ignore them in blame
