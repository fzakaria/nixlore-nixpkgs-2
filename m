From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 13 Mar 2024 20:02:08 +0000
Message-ID: <248547.c1995604716@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1995604716
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, thanks! Is this the same approach as described in https://hpc.guix.info/blog/2020/05/faster-relocatable-packs-with-fakechroot/?

From there:

> Fortunately, the little-known [audit interface of the GNU dynamic linker](https://linux.die.net/man/7/rtld-audit) comes in handy: its la_objsearch hook allows you to alter the way ld.so looks for shared libraries. Thus, [a few lines of C](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/aux-files/pack-audit.c) are all it takes to get ld.so to translate /gnu/store file names. Neat!

So, yes, that is indeed the same mechanism :).

EDIT: the use-case is slightly different though. The Guix folks use it to make closures relocatable by rewriting all search paths from `/gnu/store` to `<relocated-store-dir>`.
