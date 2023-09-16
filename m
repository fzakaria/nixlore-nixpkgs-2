From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Sat, 16 Sep 2023 12:54:36 +0000
Message-ID: <180771.c1722224421@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1722224421
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: Almost there! Dropping libresolv from the cross-Libsystem is a non-option. Just trying to build pkgsStatic.hello fails at c-ares and pkg-config when you do that. I’ve hacked around the failures using `buildPackages.stdenv`, but I’m going to need a real solution for a PR.

From what I can tell, there are four packages with issues and possible solutions:
* configd and libresolv — These need to link against Libsystem. What I’d like to try doing to fix these properly is putting together a reduced `bootstrapStdenv` that doesn’t reference either package. It just needs enough headers and the stubs to build these two packages and link them.
* Csu — Does not need to link Libsystem at all. It just needs a functioning C compiler and cctools to glue the resulting object files together. From what I understand, these aren’t even used unless you’re targeting an old version of Darwin, so it might be easiest not to include Csu at all in cross builds. Apple doesn’t even ship aarch64 stubs with its own tools.
* xnu — Tries to reference `stdenv.cc.targetPrefix`, which causes an infinite recursion. This can be fixed as mentioned above. It also needs `bootstrap_cmds` moved to `depsBuildBuild` because otherwise mig will try to invoke the cross-compiler instead of the host compiler.
