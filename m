From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Improve section on how to use Quicklisp/ASDF/other library manager for `lisp-modules`
Date: Mon, 21 Aug 2023 18:47:20 +0000
Message-ID: <248132.c1686852222@nixpkgs.nixlore.dev>
In-Reply-To: <248132@nixpkgs.nixlore.dev>
References: <248132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248132#issuecomment-1686852222
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ashvith10 - lisp-modules doesn't use Quicklisp or ASDF's `~/common-lisp` - instead, all systems are in the Nix store. You can discover what systems are packaged in `nix repl`:
```
nix-repl> :l <nixpkgs>
nix-repl> builtins.attrNames sbcl.pkgs
```Then, you can build a wrapper like this:
```
nix-repl> :b sbcl.withPackages (ps: [ ps.alexandria ps.bordeaux-threads ])
```
Then, you can load the systems like this:
```
$ /nix/store/abc...-sbcl-with-packages/bin/sbcl
* (load (sb-ext:posix-getenv "ASDF"))
* (asdf:load-system 'alexandria)
* (asdf:load-system 'bordeaux-threads)
```
Notice that ASDF is `load`'ed directly instead of using `(require 'asdf)` - this is to ensure the same version of ASDF is used on run time as was used on build time.

`sbcl.pkgs.quick-patch` seems to already exist - I don't know if that's the version that you need?. `lem-ncurses` and `lem-sdl2` are not packaged yet.

I'm not familiar with Lem build system but looks like we have to package a bunch of extensions

For examples of how to package, see [packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lisp-modules/packages.nix). You can start with `pname`, `version`, `src` and `systems` and work your way through the errors.
