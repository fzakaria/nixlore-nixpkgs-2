From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.2.2 -> 1.2.3
Date: Sat, 16 Apr 2022 14:44:42 +0000
Message-ID: <168207.c1100678871@nixpkgs.nixlore.dev>
In-Reply-To: <168207@nixpkgs.nixlore.dev>
References: <168207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168207#issuecomment-1100678871
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v1.2.3#n2293 for changes.

Notably adds some functions that are sometimes needed to be patched around previously: qsort_r, and to a lesser extent, pthread_getname_np.

On phone so not sure trust the results, but searching tree for mentions/patches for these only turns up some Darwin issues?

Anyway not sure the testing plan?
I know folks care about static builds in general and specifically Haskell.  I used to throw this at my hydra+builders for these upgrades but don't have that infra presently and not sure warrants such a use of our NixOS builders re:hydra job there.  Is very useful to see fallout before/after building all the things, and testing pkgsMusl as well as pkgsStatic.

@ofborg build pkgsMusl.gdb pkgsMusl.valgrind
