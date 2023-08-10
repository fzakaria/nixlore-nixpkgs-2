From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc crashes because of -iframework option on macos
Date: Thu, 10 Aug 2023 18:39:00 +0000
Message-ID: <248206.c1673721792@nixpkgs.nixlore.dev>
In-Reply-To: <248206@nixpkgs.nixlore.dev>
References: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206#issuecomment-1673721792
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For additional context, I ran into this while trying to [create an arduino rust project](https://blog.logrocket.com/complete-guide-running-rust-arduino/#new-arduino-project). I am using the following `shell.nix`:
> > ```nix
> > {pkgs ? import <nixpkgs> {} }:
> > pkgs.mkShell {
> >   nativeBuildInputs = with pkgs; [
> >     rustup
> >     pkgsCross.avr.buildPackages.gcc
> >   ];
> > }
> > ```
>
> ```nix
> { pkgs ? (import <nixpkgs> {}).__splicedPackages }:
> pkgs.pkgsCross.avr.mkShell {
>   nativeBuildInputs = with pkgs; [
>     rustup
>   ];
> }
> ```
>
> try this, it's more correct

Ah, thanks, I missed that answer.

If I may ask - what does the `__splicedPackages` contain?
I'm not sure if this means the issue can be closed as everything's working as intended, or if we should change something here to create a "pit of success", steering people towards the right configuration. I'll leave that decision up to you if that is okay, since you have far more experience.
