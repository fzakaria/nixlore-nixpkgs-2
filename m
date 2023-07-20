From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxManualConfig: install GDB scripts
Date: Thu, 20 Jul 2023 03:48:28 +0000
Message-ID: <221707.c1643068266@nixpkgs.nixlore.dev>
In-Reply-To: <221707@nixpkgs.nixlore.dev>
References: <221707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221707#issuecomment-1643068266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no point unpacking into /build when we're going to copy the sources into $dev later.

There is a point.  The point is not to have [circular references in the outpaths](https://github.com/NixOS/nixpkgs/issues/224694), since Nix forbids that.

This PR broke both powerpc *and* mips, and was incredibly frustrating to deal with because trying each fix requires a ~1hour build, and the end of which you get an unhelpful message from Nix about cycles so you need to inspect the failed build... but `--keep-failed` and remote builder protocol don't mix.  I really don't think this was worth it just to save a line or two in somebody's `.gdbinit` file telling the debugger where the kernel sources are.

- https://github.com/NixOS/nixpkgs/pull/228018

- https://github.com/NixOS/nixpkgs/pull/244436

A much better strategy would have been to put the sources in their own separate output (either "`-source`" or else move everything else out of "`-dev`"), since we *know* the source code never has any references to anything else in `/nix/store`.  Then cycles wouldn't be possible.  I am not going to implement this though, because I am really tired of fighting with this issue.
