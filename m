From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.stdenv.cc.cc: put static libs in $lib
Date: Fri, 13 May 2022 15:54:01 +0000
Message-ID: <163489.c1126201677@nixpkgs.nixlore.dev>
In-Reply-To: <163489@nixpkgs.nixlore.dev>
References: <163489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163489#issuecomment-1126201677
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit of this PR broke `pkgsStatic.python3Minimal`.
It fails with
```
/nix/store/4rvj9yvp5wqlq6ps55mxi5x6i8h477cb-x86_64-unknown-linux-musl-binutils-2.35.2/bin/x86_64-unknown-linux-musl-ld: cannot find -lgcc_eh
collect2: error: ld returned 1 exit status
```
I quick search pointed me towards https://libc-help.sourceware.narkive.com/gQzN0OOU/why-does-static-gnulib-include-lgcc-eh#
which is old, but at least does explain the error.
I'm not sure if this worked by accident before.
