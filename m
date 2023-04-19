From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] advi: use Dune 3
Date: Wed, 19 Apr 2023 07:32:53 +0000
Message-ID: <226802.rc1170929768@nixpkgs.nixlore.dev>
In-Reply-To: <226802.rc1170371106@nixpkgs.nixlore.dev>
References: <226802@nixpkgs.nixlore.dev> <226802.rc1170371106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226802#discussion_r1170929768
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
> @@ -34,15 +34,21 @@ ocamlPackages.buildDunePackage rec {
> [...]
>      url = "http://advi.inria.fr/advi-${version}.tar.gz";
>      hash = "sha256-c0DQHlvdekJyXCxmR4+Ut/njtoCzmqX6hNazNv8PpBQ=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace ./Makefile \
> +      --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
> +      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"

Looks like it displays correctly to me at least
```
nix-shell:~/.cache/nixpkgs-review/pr-226802-2/nixpkgs]$ nix run .#advi -- --help
warning: Git tree '/home/ulrik/.cache/nixpkgs-review/pr-226802-2/nixpkgs' is dirty
usage: /nix/store/1qp5qsx07k20l4xn5lsni2nzqag9avp9-ocaml4.14.1-advi-2.0.0/bin/advi [options] dvifile
  --center-on-cursor   redraw so that cursor is displayed
	
  --debug  General debug
  --debug-pages   debug page motion.
  --debug-positions   Debug positions in source file
  --debug-positions   Debug positions in source file
  --nopostsyncing   do not automatically redraw when syncing if needed 
	
  --scrollfast   scroll to next page instead of page_down 
	
  --showps   ask advi to print to stdout a copy
	of the PostScript program sent to gs.
  --verbose-image-access   change the cursor while loading images,
	(the default is to keep the same cursor).
  --version   print the full Active-DVI version, sub-version and release date.
  -A   ask Active-DVI to use PostScript antialiasing,
	(the default is not to use PostScript antialiasing).
  -ask   set the security policy to "Ask" mode, i.e.
	launching an external application requires explicit confirmation
	(this is the default policy).
  -autoswitch   switch back to master when refreshed
  -bbox   show the bounding box,
	(the default is to hide the bounding box).
  -bgcolor <string>  set the default background color (named, RGB, or X),
	(the default background is "white").
  -browser <com>: set the HTML files viewer command to <com>,
	(the default is "firefox").
  -cache-dir <dir>: set the cache directory to <dir>,
	(the default cache directory is "/tmp").
...
etc
```
