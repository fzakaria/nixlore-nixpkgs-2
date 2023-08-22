From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Improve section on how to use Quicklisp/ASDF/other library manager for `lisp-modules`
Date: Tue, 22 Aug 2023 12:26:07 +0000
Message-ID: <248132.c1688086625@nixpkgs.nixlore.dev>
In-Reply-To: <248132@nixpkgs.nixlore.dev>
References: <248132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248132#issuecomment-1688086625
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could try to avoid this build script, and use asdf:load-system instead. 

There were two other places with references to QL, I patched them out.

To add Lem, we can do something like this : https://github.com/Uthar/nixpkgs/commit/7c51d8ed0f015303a4cc3a58b8929600a2bcf8cd

For now I'm running it like this:

```
$ NIX_PATH=nixpkgs=https://github.com/uthar/nixpkgs/archive/lem.tar.gz nix-shell -p 'sbcl.withPackages (ps: [ ps.lem-ncurses ])'
$ sbcl
* (load (sb-ext:posix-getenv "ASDF"))
* (asdf:load-system 'lem-ncurses)
* (lem:main)
```

There is some warning about missing font, I skip it with space.

I need some help packaging the extensions, it's a lot of work
