From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Mon, 21 Feb 2022 20:18:31 +0000
Message-ID: <118481.c1047202805@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-1047202805
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still encountering this issue with cross-compiled copies of nix.  This is necessary for a repeatable bootstrap process on mips64el.

```
$ nix-build /nix/nixpkgs/ -A pkgsCross.mips64el-linux-gnuabi64.nixStatic
/nix/store/la7rzvxm7wgwqjqz397lrmbgbkwfl653-nix-static-mips64el-unknown-linux-musl-2.3.16
```
and then on the target machine:

```
$ /nix/store/la7rzvxm7wgwqjqz397lrmbgbkwfl653-nix-static-mips64el-unknown-linux-musl-2.3.16/bin/nix-env -iA hello
error: attribute 'unsafeDiscardStringContext' missing, at /nix/nixpkgs/lib/strings.nix:442:13
(use '--show-trace' to show detailed location information)
```

Can anybody enlighten me as to why the name of the directory in which the nix binary lives causes this error?

Is there a better way to use nixpkgs to cross-compile a standalone nix binary that will work on a system that does not yet have a `/nix/store`?

Also, nix expects to find certain non-executable resources (like the *.nix files in share/nix/) using a path which is hardwired at compile time.  Is there a way to override that path at runtime, in order to explain to nix that it has been moved to a different location?

In the past I have used the Debian compiler/assembler/libraries to compile nix from source code, then used that to bootstrap.  That's how I originally got mips64el working.  However that process was tricky and not very repeatable, and as part of the upstreaming process I'd really like to have a documented bootstrap process that starts by using an amd64 machine to cross-compile the nix binary that will be used for bootstrapping.  I'm having quite a difficult time doing that.
