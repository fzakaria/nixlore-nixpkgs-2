From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: use six `X` characters in `mktemp` invocation
Date: Thu, 23 Jun 2022 22:30:39 +0000
Message-ID: <178626.c1164976153@nixpkgs.nixlore.dev>
In-Reply-To: <178626@nixpkgs.nixlore.dev>
References: <178626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178626#issuecomment-1164976153
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://refspecs.linuxbase.org/LSB_3.1.0/LSB-Core-generic/LSB-Core-generic/mktemp.html
> 
> > The template should have at least six trailing 'X' characters.

One of the great parts about contributing to nixpkgs is learning unexpected stuff like this :)

> I like that stdenv is made to be very portable, that will make porting easier if some other shell is used in the future.

Well, technically `coreutils` is part of `stdenv`... in fact that was the main reason why I did not test my changes on any other shell or "utils".

I think we ought to alert people to the fact that `setup.sh` currently works with `busybox`, and there are packages which depend on this behavior.

One way to do this is to make sure that `applications/misc/hello/default.nix` fails to build if people don't preserve this behavior.  For example, `hello` deliberately passes a function (rather than an attrset) to `mkDerivation` so people are forced to make sure they don't break that capability.  Unfortunately making `hello` use `busybox` to execute `setup.sh` would add an unnecessary and large dependency to `hello`, so that isn't a good idea. 

Any ideas on how else to make sure people notice if they make changes to `setup.sh` that don't work with busybox?
