From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Sat, 15 Aug 2020 22:09:54 +0000
Message-ID: <95536.rc471038578@nixpkgs.nixlore.dev>
In-Reply-To: <95536.rc471037410@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev> <95536.rc471037410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#discussion_r471038578
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -337,6 +337,17 @@ in rec {
> [...]
> +           # This allows easy building and distributing of all derivations
> +           # needed to enter a nix-shell with
> +           #   nix-build shell.nix -A inputDerivation
> +           inputDerivation = derivation (derivationArg // {
> +             _derivation_original_builder = derivationArg.builder;
> +             _derivation_original_args = derivationArg.args;
> +             builder = stdenv.shell;
> +             args = [ "-c" " export > $out" ];

:+1: 
I'm still somewhat new to Nix ~6months (non-NixOS user); and a big fan of comments with rationale :)
