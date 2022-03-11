From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Fri, 11 Mar 2022 04:21:56 +0000
Message-ID: <161158.rc824375611@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc822295406@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc822295406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r824375611
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -482,6 +482,55 @@ rec {
> [...]
> +  mipsisa64r6-linux-gnuabin32   = { gcc = { arch = "mips64r6"; abi = "n32"; }; };
> +  mipsisa64r6el-linux-gnuabin32 = { gcc = { arch = "mips64r6"; abi = "n32"; }; };
> +
> +  # 64bit pointers
> +  mips64-linux-gnuabi64         = { gcc = { arch = "mips64r2"; abi =  "64"; }; };
> +  mips64el-linux-gnuabi64       = { gcc = { arch = "mips64r2"; abi =  "64"; }; };
> +  mipsisa64r6-linux-gnuabi64    = { gcc = { arch = "mips64r6"; abi =  "64"; }; };
> +  mipsisa64r6el-linux-gnuabi64  = { gcc = { arch = "mips64r6"; abi =  "64"; }; };

Note: for bi-endian processors these `gcc = { ... }` specifications are ambiguous.  GCC needs to be told which endian (big or little) it is generating code for.  Currently it is getting that information from the `config`.

> BTW see also https://github.com/NixOS/nixpkgs/blob/master/lib/systems/architectures.nix.  That file is sadly not really engaged with everything else very much

That's probably okay... the entries in this table are just compilation customization, like adding `-O3` or `-funroll-loops`.  I don't know if they even need to interact with `lib/systems/` aside from than maybe a sanity check (like if people try to specify `cascadelake` on `aarch64-linux-gnu`).  Changing these flags won't break your ability to link dynamically (but changing the ABI would) nor will it break your ability to use a kernel that was compiled differently (but changing endianness would).  You can compile your program, its libc, and the kernel all with completely different `march=` settings and they will work together (as long as they each worked independently).

GNU tuples capture the things that a binary, libc, and kernel need to agree on in order to be usable together.  So I'd suggest that a nixpkgs "platform" really ought to be exactly equivalent to a parsed GNU 5-tuple.  Missing fields are filled in using obvious defaults if they exist; otherwise parsing fails.

```nix
{
  # the identity function on any input it does not reject
  roundtrip = parsed_platform: parsePlatform (toGnuTupleString parsed_platform);

  # idempotent; apply this to builtins.system to detect the build platform
  canonicalize = gnu_tuple: toGnuTupleString (parsePlatform gnu_tuple);
}
```

Any customization beyond the GNU 5-tuple is the private business of an individual derivation.  A derivation usually wants to make sure that it has the same `hostPlatform` as any `buildInputs` that get linked with the derivation's output; just comparing their canonicalized 5-tuples for equality should be enough.  I can't think of any good reason for a derivation to look at what `march=` flag was used to compile its `buildInputs`.

Debian [lists two reasons why they have their own architecture names](https://wiki.debian.org/Multiarch/Tuples#Why_not_use_GNU_triplets.3F) (i386, amd64, etc) instead of using gnu tuples (i686-linux-gnu, x86_64-linux-gnu, etc).  One of the reasons no longer applies because they pushed the fix back upstream into GCC/binutils (arm vs armhf).  The other reason only applies to 32-bit x86, which at this point in time is no longer sprouting any new flavors and can probably be dealt with by simply making a few one-time arbitrary decisions.  It looks like they would have decided differently if they were making the decision today.
