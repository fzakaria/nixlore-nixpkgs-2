From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Mon, 31 May 2021 08:16:52 +0000
Message-ID: <124888.rc642303517@nixpkgs.nixlore.dev>
In-Reply-To: <124888.patch.5efbcf8d7eef@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev> <124888.patch.5efbcf8d7eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#discussion_r642303517
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -138,7 +138,13 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
> [...]
>      ++ lib.optional nativeComp "--with-native-compilation"
>      ++ lib.optional withImageMagick "--with-imagemagick"
> -    ;
> +  ;
> +
> +  # Emacs checks for arm-apple-darwin, but our configuration is
> +  # aarch64-apple-darwin. Force enable DO_CODESIGN.
> +  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''

I looked at this in more detail, and it looks like emacs itself has been churning between `arm` and `aarch64`, but the [most recent commit](https://git.savannah.gnu.org/cgit/emacs.git/commit/?id=a88f63500e475f842e5fbdd9abba4ce122cdb082) uses `aarch64`. If we backport this change as a patch then we know when to remove it (when it conflicts).
