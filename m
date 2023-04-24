From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Mon, 24 Apr 2023 04:56:19 +0000
Message-ID: <225963.c1519381058@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1519381058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Aha!
> 
> Haha, what is this in reference to?

I thought I had a clever way to fix this so that `autoPatchelf` would "just work".  Unfortunately it was unsuccessful.

The basic problem here is that `glibc`:
- uses `dlopen()` to load `libgcc_s.so`
- doesn't use `DT_NEEDED` and `RPATH` to find `libgcc_s.so` -- instead the list of places it is allowd to look is set at compile time (`user-trusted-dirs`) and **is not** an ELF entry.  So `autoPatchelf` can't see this special link nor can `patchelf` modify it.

One possible solution would be to add a (totally unnecessary) `DT_NEEDED` for `libgcc_s.so` and an `RPATH` entry for `/nix/store/...-libgcc/lib`.  This would make `autoPatchelf` "just work" the way it always did.

I'm a bit wary about going this route because it will make people expect that they can use `patchelf` to *change* this path -- in other words, they might start to expect that they can move `libgcc_s` somewhere else, and then `patchelf glibc.so` in order to tell it where it was moved to.  Unfortunately you can't do that, and the glibc developers don't seem to want to change that.

So I fear that although adding a phony `RPATH` to `glibc` would risk a lot of confusion.

Probably the best long-term solution is to cook up some new nixpkgs-custom ELF table name for these "pointers that `patchelf` can read but can't write", teach `patchelf` about them, and then use them.  But that is a pretty major undertaking... by the time it gets done and we wait for a new `patchelf` release, all the `autoPatchelf` invocations will probably have been manually updated.

Anyways, that's a brain dump of what I know about the situation.  Unfortunately I think at this immediate moment, simply adding `stdenv.cc.cc.libgcc or null` to all the `autoPatchelf` calls is probably the way to go.
