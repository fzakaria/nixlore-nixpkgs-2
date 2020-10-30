From: "braunse" <braunse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Use asciidoctor instead of asciidoc for manpages
Date: Fri, 30 Oct 2020 05:54:24 +0000
Message-ID: <102020.rc514885596@nixpkgs.nixlore.dev>
In-Reply-To: <102020.rc514620894@nixpkgs.nixlore.dev>
References: <102020@nixpkgs.nixlore.dev> <102020.rc514620894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102020#discussion_r514885596
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -145,7 +145,7 @@ stdenv.mkDerivation {
>        }
>  
>        # Install git-subtree.
> -      make -C contrib/subtree install ${stdenv.lib.optionalString withManual "install-doc"}
> +      make -C contrib/subtree install ${stdenv.lib.optionalString withManual "USE_ASCIIDOCTOR=1 install-doc"}
>        rm -rf contrib/subtree

I just tried that, but `installFlags` is not mentioned in the make install invocation for `contrib/subtree`, so it fails trying to fall back to asciidoc. Same thing on line 234:

```nix
   + stdenv.lib.optionalString withManual ''# Install man pages and Info manual
       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES USE_ASCIIDOCTOR=1 PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html install-info \
         -C Documentation ''
```
