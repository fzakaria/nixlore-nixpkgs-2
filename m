From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Sat, 28 May 2022 15:44:55 +0000
Message-ID: <107251.rc884149373@nixpkgs.nixlore.dev>
In-Reply-To: <107251.rc873173027@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev> <107251.rc873173027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#discussion_r884149373
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
> @@ -44,6 +44,12 @@ stdenv.mkDerivation rec {
>    doCheck = false; # fails
>    doInstallCheck = false; # fails
>  
> +  # set TAR_OPTIONS environment variable to make archives reproducible
> +  # https://github.com/NixOS/nixpkgs/issues/106643
> +  setupHook = writeText "setup-hook" ''
> +    export TAR_OPTIONS="''${SOURCE_DATE_EPOCH:+--mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --numeric-owner} --sort=name ''${TAR_OPTIONS:-}"

That's _the_ (only) way to anti-quote `${` inside "indented string" literals in nix expressions.  Docs: https://nixos.org/manual/nix/stable/expressions/language-values.html#simple-values
