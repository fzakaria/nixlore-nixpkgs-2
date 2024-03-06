From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 06 Mar 2024 13:30:38 +0000
Message-ID: <248547.c1980878985@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1980878985
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @SomeoneSerge

>>> +* Sometimes you just want to change a set of system libraries for a set of
>>> +  programs without changing the system default. For instance, if you have
>>> +  different GPUs requiring different libGL, CUDA, and/or OpenCL
>>> +  implementations. (Though, specifically for libGL there are better solutions
>>> +  for per-screen routing of OpenGL calls.)

>> And the other issue ("change a set of system libraries for a set of programs without changing the system default") doesn't seem applicable in the context of NixOS where DT_RUNPATH is used in build products which takes precedence over LD_FALLBACK_PATH. Or am I missing something here?

> I think this is just a slightly misleading wording. The comment specifically enumerates various impurely-linked drivers, so I presume that is what was meant by "system libraries"

With `LD_FALLBACK_PATH` you can overwrite e.g. the default `libpng` for an unmodified Non-Nixpkgs-built binary running on NixOS without the use of `patchelf`, which can be useful if the binary is signed, for example.

So I don't think it's misleading, but do propose a better wording if you think it would make more sense.

> @SomeoneSerge
>
> On pkgs/development/libraries/glibc/common.nix:
>
> On the second thought, I'd vote for adding a top-level attribute (analogous to `glibc-ld-fallback` in the linked [snippet](https://gist.github.com/SomeoneSerge/ea04b4fce1ff977f5675fad17e058f7a)) so that the CI would signal us if the patch rots

Personally, I think a better solution is to add `pkgsGlibcLdFallback` like I did in the new patch, so now with an empty `~/.config/nixpkgs/config.nix`:
```
$ nix-instantiate -A glibc
/nix/store/<hash>-glibc-2.38-44.drv
$ nix-instantiate -A pkgsGlibcLdFallback.glibc
/nix/store/<hash>-glibc-ldfallback-2.38-44.drv
```
which would allow you to just add build tests for any relevant packages into `release.nix` like it is done for `pkgsMusl` packages there on master.

(Though, I'm not going to really argue for or against that patch being included in this PR and/or doing `release.nix` that way. I just added as a demo.)

>> ldd does not pick up libraries from LD_FALLBACK_PATH, I tried and failed to figure out why exactly. Would be nice if somebody
>> could help figuring out what needs to be changed there to make it work, so that this patch can be upstreamed to glibc.

>This actually seems to work just fine for me. I had to slightly modify the previous snippet because some small things about cuda
>broke again: https://gist.github.com/SomeoneSerge/4dec41a7b7ff777fd202d048d5003a46

Thanks for checking! I did think that in the migration from 2.27 to 2.33 I likely fixed that issue, but I was too lazy to recheck. I updated the OP post.

@jeff-hykin

> what is functional difference between putting a directory at the front of LD_FALLBACK_PATH putting a directory at the back of LD_LIBRARY_PATH? It seems like they would end up having the same order of operation

Each program/library ELF can specify (among other things) their own `DT_RUNPATH`, which would be used with higher priority than paths from `LD_FALLBACK_PATH` but lower priority than those in `LD_LIBRARY_PATH`.
(And there's also `ldconfig`, which is not used on NixOS.)
From the patch:
```patch
diff --git a/elf/link.h b/elf/link.h
index 3b5954d981..9b227530ed 100644
--- a/elf/link.h
+++ b/elf/link.h
@@ -130,6 +130,7 @@ enum
     LA_SER_LIBPATH = 0x02,    /* Directory from LD_LIBRARY_PATH.  */
     LA_SER_RUNPATH = 0x04,    /* Directory from RPATH/RUNPATH.  */
     LA_SER_CONFIG = 0x08,     /* Found through ldconfig.  */
+    LA_SER_FALLBACK = 0x20,   /* Directory from LD_FALLBACK_PATH.  */
     LA_SER_DEFAULT = 0x40,    /* Default directory.  */
     LA_SER_SECURE = 0x80      /* Unused.  */
   };
```
So, yes, the order from your edited comment is mostly correct. Except for the `RT_RPATH` bit, which is also deprecated AFAIK.

Also, @SomeoneSerge and @jeff-hykin, thanks for your kind words of encouragement, I slept really nice after reading those :)
