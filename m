From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Sat, 29 Apr 2023 16:56:44 +0000
Message-ID: <209525.c1528828836@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-1528828836
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried:

    $ diff lilypond-{orig,mod}.nix
    3a4
    > , freefont_ttf, makeFontsConf 
    63a65,68
    >   };
    > 
    >   FONTCONFIG_FILE = lib.optional stdenv.isDarwin makeFontsConf {
    >     fontDirectories = [ freefont_ttf ];

but I suspect I'm using `nix-shell` incorrectly (I'm still contentedly using Nix as a magic wand):

    $ nix-shell lilypond-mod.nix 
    error: cannot evaluate a function that has an argument without a value ('stdenv')
    
           Nix attempted to evaluate a function as a top level expression; in
           this case it must have its arguments supplied either by default
           values, or passed explicitly with '--arg' or '--argstr'. See
           https://nixos.org/manual/nix/stable/#ss-functions.
    
           at /private/tmp/lilypond-mod.nix:1:3:
    
                1| { stdenv, lib, fetchurl, ghostscript, gyre-fonts, texinfo, imagemagick, texi2html, guile
                 |   ^
                2| , python3, gettext, flex, perl, bison, pkg-config, autoreconfHook, dblatex
    admetus:/tmp>
