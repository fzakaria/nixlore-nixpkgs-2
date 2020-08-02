From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: allow empty hash
Date: Sun, 02 Aug 2020 17:08:46 +0000
Message-ID: <89885.c667699834@nixpkgs.nixlore.dev>
In-Reply-To: <89885@nixpkgs.nixlore.dev>
References: <89885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89885#issuecomment-667699834
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I think I'm hitting an error on this:
 Output (expand for `--show-trace` output):
```
$ nix eval nixpkgs.tmux
error: anonymous function at /home/baloo/dev/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'hash', at /home/baloo/dev/nixpkgs/pkgs/development/interpreters/python/fetchpypi.nix:26:6
(use '--show-trace' to show detailed location information)
```
```
$ nix eval --show-trace nixpkgs.tmux
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: `types.list` is deprecated; use `types.listOf` instead
trace: warning: types.string is deprecated because it quietly concatenates strings
trace: types.optionSet is deprecated; use types.submodule instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
error: while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'stdenv' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:202:18:
while evaluating the attribute 'out' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:17:7:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'initialPath' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/default.nix:114:14:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'stdenv' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:202:18:
while evaluating the attribute 'out' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:17:7:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'defaultNativeBuildInputs' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/default.nix:114:14:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'stdenv' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:202:18:
while evaluating the attribute 'out' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:17:7:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'defaultNativeBuildInputs' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/default.nix:114:14:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'bintools' at /home/baloo/dev/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:99:10:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'bintools_bin' at /home/baloo/dev/nixpkgs/pkgs/build-support/bintools-wrapper/default.nix:82:10:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'nativeBuildInputs' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:218:11:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'nativeBuildInputs' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:218:11:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'all' at /home/baloo/dev/nixpkgs/lib/customisation.nix:149:12:
while evaluating the attribute 'pkgs' at /home/baloo/dev/nixpkgs/pkgs/development/interpreters/perl/default.nix:110:7:
while evaluating the attribute 'version' at /home/baloo/dev/nixpkgs/pkgs/top-level/perl-packages.nix:22348:3:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'drvAttrs' at /nix/store/6annsr58zdx7w6zwda1zc7rpl6m1md2p-nix-2.3.7/share/nix/corepkgs/derivation.nix:12:14:
while evaluating the attribute 'buildInputs' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:221:11:
while evaluating the attribute 'out' at /home/baloo/dev/nixpkgs/lib/customisation.nix:153:11:
while evaluating the attribute 'all' at /home/baloo/dev/nixpkgs/lib/customisation.nix:149:12:
while evaluating the attribute 'pkgs' at /home/baloo/dev/nixpkgs/pkgs/development/interpreters/perl/default.nix:110:7:
while evaluating the attribute 'perlPackages' at /home/baloo/dev/nixpkgs/pkgs/top-level/perl-packages.nix:22:3:
while evaluating the attribute 'OpenGL' at /home/baloo/dev/nixpkgs/pkgs/top-level/perl-packages.nix:14917:3:
while evaluating the attribute 'outPath' at /home/baloo/dev/nixpkgs/lib/customisation.nix:164:7:
while evaluating the attribute 'buildInputs' of the derivation 'perl5.30.3-OpenGL-0.70' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'glu-9.0.1' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildCommand' of the derivation 'libGL-1.3.1' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'libglvnd-1.3.1' at /home/baloo/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'libX11-1.6.8' at /home/baloo/dev/nixpkgs/pkgs/servers/x11/xorg/default.nix:706:5:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'xorgproto-2019.1' at /home/baloo/dev/nixpkgs/pkgs/servers/x11/xorg/default.nix:2682:5:
while evaluating the attribute 'out.outPath' at /home/baloo/dev/nixpkgs/lib/customisation.nix:156:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'meson-0.54.2' at /home/baloo/dev/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:108:3:
while evaluating 'chooseDevOutputs' at /home/baloo/dev/nixpkgs/lib/attrsets.nix:475:22, called from undefined position:
while evaluating 'optionals' at /home/baloo/dev/nixpkgs/lib/lists.nix:270:5, called from /home/baloo/dev/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:120:8:
while evaluating 'hasSuffix' at /home/baloo/dev/nixpkgs/lib/strings.nix:212:5, called from /home/baloo/dev/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:120:23:
while evaluating the attribute 'src.name' at /home/baloo/dev/nixpkgs/pkgs/development/tools/build-managers/meson/default.nix:13:3:
while evaluating 'makeOverridable' at /home/baloo/dev/nixpkgs/lib/customisation.nix:67:24, called from /home/baloo/dev/nixpkgs/pkgs/development/tools/build-managers/meson/default.nix:13:9:
while evaluating anonymous function at /home/baloo/dev/nixpkgs/pkgs/development/interpreters/python/fetchpypi.nix:23:21, called from /home/baloo/dev/nixpkgs/lib/customisation.nix:69:16:
anonymous function at /home/baloo/dev/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'hash', at /home/baloo/dev/nixpkgs/pkgs/development/interpreters/python/fetchpypi.nix:26:6
```
I'm running nix-2.3.7 (which I believe to be up to date) and I think no releases of nix currently includes NixOS/nix#3674
