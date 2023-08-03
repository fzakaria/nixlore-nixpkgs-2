From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:07:29 +0000
Message-ID: <246577.c1663864373@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1663864373
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I deleted my comments regarding `-Wno-implicit-function-declaration` because I missed that it was for a specific clang. I do wonder whether it’s really necessary considering #234710 will require fixing those issues anyway, and many have been fixed already, but since it doesn’t really affect Darwin, I’m less concerned about it
>
> I dug into this a little more. Note that there were two places I added it, one affects the build of compiler-rt, and was `clangUseLLVM`. The latter I had to do to get `pkgsLLVM.db48` building, this failed in the configure step with:
>
> ```
>        > checking for mutexes... UNIX/fcntl
>        > configure: WARNING: NO SHARED LATCH IMPLEMENTATION FOUND FOR THIS PLATFORM.
>        > configure: error: Unable to find a mutex implementation
> ```
I’d have expected that to have been fixed by #241178 and #242060. I do sometimes test Linux, but I don’t check pkgsLLVM. Fixing things on Darwin is already a fair bit of work. 😅

> Where what is going on internally is that the compiler is failing because of implicit function declaration. I suspect there will be a lot of software out there which now fails (in non-obvious ways like the above) with the implicit function declaration issue, and I didn't want to keep bumping into it so I decided to put it in clangUseLLVM for now. Which I admit is not ideal, but finding and fixing all of the 'broken in nonobvious ways' configure scripts which could be affected by this doesn't seem straightforward either.

I’ve spent the last few months trying to proactively address these before #241692 is merged. Many of these issues are fixed upstream, so I just need to pull the appropriate patches or bump the version in nixpkgs. Where it gets painful is with old stuff that’s still packaged and provided (like Berkley DB, which has the added annoyance you can’t use patches from newer versions due to the licensing changes).

Anyway, as long as this error remains enabled on Darwin by default in the stdenv, it can be suppressed as-needed for pkgsLLVM on Linux (unless Linux maintainers indicate otherwise of course). What I don’t want is for Darwin to deviate by default from upstream when they’ve chosen to promote a particular warning has been promoted to an error.

> The compiler-rt build is broken with undeclared functions because nixpkgs patches out the `#include <assert.h>` so we can do a no-libc build. Previously this just gave a warning of implicit function declaration, but in more recent versions of clang this is an error.
>
> What I don't understand is why compiler-rt is including this from libc anyway, since I would expect it to build without libc. So it seems possible this is a compiler-rt bug? I don't see how we can provide an assert.h / assert definition without libc, and I expect that the compiler-rt builtins should work without it in principle, no?

That does sound like a bug. I guess this has “worked” in the past because no one has actually tried linking against whichever compiler-rt runtime is using assert on a no-libc build.

[gist]: https://gist.github.com/reckenrode/bf3161814800572e8d38fee52ff3ae40
