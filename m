From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Multiple ghc-9.4.x build fixes
Date: Thu, 02 Feb 2023 11:14:01 +0000
Message-ID: <214145.rc1094382081@nixpkgs.nixlore.dev>
In-Reply-To: <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
References: <214145@nixpkgs.nixlore.dev> <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214145#discussion_r1094382081
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -184,22 +184,38 @@ in {
> [...]
> +  # text >=1.0.0.0 && <1.3.
> +  glib = addExtraLibrary pkgs.pcre2 (doJailbreak super.glib);
> +  cairo = addExtraLibraries [pkgs.pcre2 pkgs.xorg.libXdmcp] (doJailbreak super.cairo);
> +
> +  # In addition to the overrides required by glib and cairo, pango needs the
> +  # pkg-config file for mount.pc, which in turn requires a whole lot of other
> +  # pkg-config files.
> +  pango = addExtraLibraries (with pkgs; [pcre2 xorg.libXdmcp util-linuxMinimal libselinux libsepol pcre fribidi libthai libdatrie]) (doJailbreak super.pango);

Same note about https://github.com/haskell/cabal/issues/8455.
