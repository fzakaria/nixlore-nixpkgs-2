From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Wed, 02 Jun 2021 04:00:27 +0000
Message-ID: <124888.rc643635025@nixpkgs.nixlore.dev>
In-Reply-To: <124888.rc642303517@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev> <124888.rc642303517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#discussion_r643635025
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

Hmm. Add a link to the upstream change for context. This `sed` is probably the easiest way to make the required change.
