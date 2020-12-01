From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: make manual reproducible
Date: Tue, 01 Dec 2020 07:25:09 +0000
Message-ID: <105498.rc533120730@nixpkgs.nixlore.dev>
In-Reply-To: <105498.rc533018138@nixpkgs.nixlore.dev>
References: <105498@nixpkgs.nixlore.dev> <105498.rc533018138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105498#discussion_r533120730
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -230,7 +237,7 @@ stdenv.mkDerivation {
>        '')
>  
>     + stdenv.lib.optionalString withManual ''# Install man pages and Info manual
> -       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES USE_ASCIIDOCTOR=1 PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html install-info \
> +       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES USE_ASCIIDOCTOR=1 PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html \

yes, those are part of the `install` target in `-C Documentation`
