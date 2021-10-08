From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bpftrace: 0.13.0 failing to build
Date: Fri, 08 Oct 2021 07:10:03 +0000
Message-ID: <140358.c938400502@nixpkgs.nixlore.dev>
In-Reply-To: <140358@nixpkgs.nixlore.dev>
References: <140358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140358#issuecomment-938400502
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem turned out to be far sillier than I expected: after bisecting down to [this commit](https://github.com/libbpf/libbpf/commit/471e7c241d30df733e51e75be39040c8da175e42) and removing changes until I found the minimum reproducible example, it turned out that culprit was this function:
```c
static inline bool btf_is_float(const struct btf_type *t)
{
	return btf_kind(t) == BTF_KIND_FLOAT;
}
```
That's right. A static inline function, certainly nothing that could affect linkage in any way, right?

Except... `BTF_KIND_FLOAT` is a very recent addition to the kernel, and as such does not yet exist in the version of Linux we ship by default (as of the time of writing, this is 5.10).

When building `libbpf`, the version of your kernel headers is largely irrelevant, since they just vendor the lot. But when other packages depend on `libbpf`, we now have a problem: everything else uses kernel headers provided by us, which default to a version that lack this definition. Which causes everything that pulls in `<bpf/btf.h>` to, without hesitation, explode.

You might be wondering how this ties into `bpftrace`. Well, it turns out that when `libbpf` was first [added to the build system](https://github.com/iovisor/bpftrace/pull/734/commits/81404dcf3dffbf38dc8b91c76c6a2fbe4faf00ec#diff-4c213e1eee001766b65fce310916f04ae67e826511c5701f362ce2519e88c085), this was specifically for the purpose of [adding BTF support](https://github.com/iovisor/bpftrace/pull/734/commits/7a2950d5ece21d4bf6f5b7c3c20ee41d64077494#diff-148715d6ea0c0ea0a346af3f6bd610d010d490eca35ac6a9b408748f7ca9e3f4R35-R39). This is an optional feature, and thus the library isn't marked as `REQUIRED`.

Fast-forward a bit, and it turns out that `libbpf` is quite a useful library, and `bpftrace` now depends on it for lots of different things! These aren't optional any more, of course, but since `libbpf` is already being linked in due to the BTF-specific conditional (which is predicated on the existence of a symbol that appeared several versions before our current minimum supported version (which is to say that it's guaranteed to succeed)), everything seems to work just fine.

That is, until the conditional fails. The one that's guaranteed to succeed. Or, well, *would* be guaranteed to succeed if there weren't an unexpected way that the check could still fail.

So it turns out that CMake's `check_symbol_exists` function doesn't do a sanity check to ensure that you pass it a header that can be evaluated, by itself, without issues. And thus, is unable to distinguish between the case where the symbol isn't present, and the case where your header file is simply just borked.

And it turns out we have exactly such a situation with `BTF_KIND_FLOAT`.

Which then causes the conditional to fail.

Which then causes `libbpf` to not get linked in.

Which causes that *absurd* error message we're presented with.

While this definitely needs to be fixed upstream *before* it can cause any more people to be exposed to near-lethal doses of linker errors, for now I've created [a PR](https://github.com/NixOS/nixpkgs/pull/140930) that adds a compatibility definition of `BTF_KIND_FLOAT` to our `libbpf` derivation, which will allow us to build `bpftrace` without any issues.
