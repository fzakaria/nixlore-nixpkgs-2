From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval of nixpkgs fails (flakes)
Date: Mon, 26 Oct 2020 17:19:04 +0000
Message-ID: <97176.c716700275@nixpkgs.nixlore.dev>
In-Reply-To: <97176@nixpkgs.nixlore.dev>
References: <97176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97176#issuecomment-716700275
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been seeing this for a while and opened https://github.com/NixOS/nixpkgs/issues/100863 for it. Copying @lopsided98's comment:

> This occurs in 2.3 as well. It looks like it is trying to recursively evaluate the derivation and eventually reaches something that fails. Note that the `--raw` option seems to prevent this and causes the output path to be printed.
> 
> What actually is the expected output here without the `--raw` option?
> 
> This is an example trace:
> 
> ```
> trace: lib.zip is deprecated, use lib.zipAttrsWith instead
> trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
> trace: warning: lib.readPathsFromFile is deprecated, use a list instead
> trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
> trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
> error: while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'stdenv' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:202:18:
> while evaluating the attribute 'out' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:17:7:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'initialPath' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/default.nix:118:14:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'stdenv' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:202:18:
> while evaluating the attribute 'out' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:17:7:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'defaultNativeBuildInputs' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/default.nix:118:14:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'stdenv' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:202:18:
> while evaluating the attribute 'out' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:17:7:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'defaultNativeBuildInputs' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/default.nix:118:14:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'bintools' at /home/ben/Documents/Projects/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:114:10:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'bintools_bin' at /home/ben/Documents/Projects/nixpkgs/pkgs/build-support/bintools-wrapper/default.nix:82:10:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'nativeBuildInputs' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:218:11:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'nativeBuildInputs' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:218:11:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'all' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:149:12:
> while evaluating the attribute 'pkgs' at /home/ben/Documents/Projects/nixpkgs/pkgs/development/interpreters/perl/default.nix:115:7:
> while evaluating the attribute 'version' at /home/ben/Documents/Projects/nixpkgs/pkgs/top-level/perl-packages.nix:23020:3:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'drvAttrs' at /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
> while evaluating the attribute 'buildInputs' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:221:11:
> while evaluating the attribute 'out' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:153:11:
> while evaluating the attribute 'all' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:149:12:
> while evaluating the attribute 'pkgs' at /home/ben/Documents/Projects/nixpkgs/pkgs/development/interpreters/perl/default.nix:115:7:
> while evaluating the attribute 'OpenGL' at /home/ben/Documents/Projects/nixpkgs/pkgs/top-level/perl-packages.nix:15350:3:
> while evaluating the attribute 'outPath' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:164:7:
> while evaluating the attribute 'buildInputs' of the derivation 'perl5.32.0-OpenGL-0.70' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
> while evaluating the attribute 'propagatedBuildInputs' of the derivation 'glu-9.0.1' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
> while evaluating the attribute 'buildCommand' of the derivation 'libGL-1.3.2' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
> while evaluating the attribute 'buildInputs' of the derivation 'libglvnd-1.3.2' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
> while evaluating the attribute 'buildInputs' of the derivation 'libX11-1.6.8' at /home/ben/Documents/Projects/nixpkgs/pkgs/servers/x11/xorg/default.nix:706:5:
> while evaluating the attribute 'nativeBuildInputs' of the derivation 'xorgproto-2019.1' at /home/ben/Documents/Projects/nixpkgs/pkgs/servers/x11/xorg/default.nix:2682:5:
> while evaluating the attribute 'out.outPath' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:156:13:
> while evaluating the attribute 'nativeBuildInputs' of the derivation 'meson-0.55.1' at /home/ben/Documents/Projects/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:110:5:
> while evaluating 'chooseDevOutputs' at /home/ben/Documents/Projects/nixpkgs/lib/attrsets.nix:475:22, called from undefined position:
> while evaluating 'optionals' at /home/ben/Documents/Projects/nixpkgs/lib/lists.nix:270:5, called from /home/ben/Documents/Projects/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:122:10:
> while evaluating 'hasSuffix' at /home/ben/Documents/Projects/nixpkgs/lib/strings.nix:212:5, called from /home/ben/Documents/Projects/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:122:25:
> while evaluating the attribute 'src.name' at /home/ben/Documents/Projects/nixpkgs/pkgs/development/tools/build-managers/meson/default.nix:14:3:
> while evaluating 'makeOverridable' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:67:24, called from /home/ben/Documents/Projects/nixpkgs/pkgs/development/tools/build-managers/meson/default.nix:14:9:
> while evaluating anonymous function at /home/ben/Documents/Projects/nixpkgs/pkgs/development/interpreters/python/fetchpypi.nix:23:21, called from /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:69:16:
> anonymous function at /home/ben/Documents/Projects/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'hash', at /home/ben/Documents/Projects/nixpkgs/pkgs/development/interpreters/python/fetchpypi.nix:26:6
> ```

The most pressing question is:

> What actually is the expected output here without the `--raw` (or `--json`) option?
