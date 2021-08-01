From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `i686`: with and without SSE2
Date: Sun, 01 Aug 2021 18:10:15 +0000
Message-ID: <132217.c890563860@nixpkgs.nixlore.dev>
In-Reply-To: <132217@nixpkgs.nixlore.dev>
References: <132217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132217#issuecomment-890563860
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, 32-bit platforms have to be refactored after 64-bit ones: `i386-linux`, `i486-linux`, `i586-linux`, `i686-linux` to drop in favor of `x86_32-linux` (and `armv*-linux` in favor or `aarch32-linux`) allowing to choose exact architecture in `gcc.arch`/`gcc.tune`/`gcc.fpu`/`gcc.fpmath`; the most popular ones suppose to be `pentium4` or even `core2`: `rust` builds for `pentium4` by default (not for `i686` as one may expect looking at `i686-linux` platform name) as seen in the snippets above, and it was ok for everybody except @petabyteboy who wanted `pentiumpro`; original `i386`...`i686` are well out of the scope.
