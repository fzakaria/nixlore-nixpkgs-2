From: "rene-tobner" <rene-tobner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked
Date: Mon, 09 May 2022 12:06:15 +0000
Message-ID: <172061.c1121013278@nixpkgs.nixlore.dev>
In-Reply-To: <172061@nixpkgs.nixlore.dev>
References: <172061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172061#issuecomment-1121013278
X-GitHub-Login: rene-tobner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, how to call the function in my default.nix and not from command line?

When I try to use callPackage inside the file, I get:
``` sh
error: syntax error, unexpected ',', expecting '.' or '='

       at /home/rtb/code/spectrwm/default.nix:8:6:

            7| callpackage
            8| { lib, stdenv, fetchFromGitHub, pkg-config, xorg }:
```
and just passing pkgs directly after the function definition, like below, doesn't help either:
``` nix
let
  pkgs = import <nixpkgs> {};
in

{ lib, stdenv, fetchFromGitHub, pkg-config, xorg }:

stdenv.mkDerivation {
  pname = "spectrwm";
  version = "3.4.1";
[...]
  meta = with lib; {
    description = "A tiling window manager";
    homepage    = "https://github.com/conformal/spectrwm";
    maintainers = with maintainers; [ christianharke ];
    license     = licenses.isc;
    platforms   = platforms.all;

    longDescription = ''
      spectrwm is a small dynamic tiling window manager for X11. It
      tries to stay out of the way so that valuable screen real estate
      can be used for much more important stuff. It has sane defaults
      and does not require one to learn a language to do any
      configuration. It was written by hackers for hackers and it
      strives to be small, compact and fast.
    '';
  };

} pkgs
```
