From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Multiple ghc-9.4.x build fixes
Date: Thu, 02 Feb 2023 11:13:54 +0000
Message-ID: <214145.rc1094381974@nixpkgs.nixlore.dev>
In-Reply-To: <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
References: <214145@nixpkgs.nixlore.dev> <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214145#discussion_r1094381974
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -184,22 +184,38 @@ in {
> [...]
> +  # recent versions of Cabal require. This leads to builds like cairo and glib
> +  # failing during the Setup.hs phase: https://github.com/gtk2hs/gtk2hs/issues/323.
> +  gtk2hs-buildtools = appendPatch ./patches/gtk2hs-buildtools-fix-ghc-9.4.x.patch super.gtk2hs-buildtools;
> +
> +  # Package 'libpcre2-8', required by 'glib-2.0', not found.
> +  # text >=1.0.0.0 && <1.3.
> +  glib = addExtraLibrary pkgs.pcre2 (doJailbreak super.glib);
> +  cairo = addExtraLibraries [pkgs.pcre2 pkgs.xorg.libXdmcp] (doJailbreak super.cairo);

Same note about https://github.com/haskell/cabal/issues/8455.
