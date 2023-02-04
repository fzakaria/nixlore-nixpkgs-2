From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig: builds for -march=native by default
Date: Sat, 04 Feb 2023 01:30:30 +0000
Message-ID: <185665.c1416592467@nixpkgs.nixlore.dev>
In-Reply-To: <185665@nixpkgs.nixlore.dev>
References: <185665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1416592467
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, upstream here. I'd like to provide some perspective from this side of things, and then we can meet in the middle, for the benefit of our mutual users.

Zig packages do not necessarily have an optimization mode or a target. Consider, for example, a package which uses the zig build system, but only uses it compiles a tool for the host and then run it at build time to produce documentation, and the only thing installed to $prefix is some HTML files. In such case there will be no optimization flags or target flags exposed.

On the other hand, most zig projects, at least today, do install target-specific build artifacts, and that is why the zig build system has a way to ask for optimization mode and target with a standard set of flags. However, **nix cannot assume the existence of `-Dtarget`, `-Dcpu`, or `-Drelease` options**.

Regarding determinism - Zig guarantees deterministic builds when the optimization mode is a release build rather than a debug build. When building a Zig package, **nix must always choose a release mode, rather than debug mode**. It would be unthinkable to ship debug builds to users who install applications via nix. Zig packages generally will choose between one or two options when exposing optimization options:
 1. They have a preferred release mode, in which case they expose a boolean `-Drelease` flag, and make their own choice in the build script.
 2. They leave the decision up to the user, in which case, `-Drelease-safe`, `-Drelease-small`, or `-Drelease-fast` can be used.

I'd like to push back on the shortcomings mentioned earlier in this thread:

> that doesn't cover software like ncdu, which uses a makefile, which didn't/doesn't have these flags

ncdu at least now has adjusted its makefile to address this problem, and is already fixed in the nix package. This problem is solved. I argue that its makefile should have been patched rather than patching the zig compiler itself, when the problem existed.

> it's manually specified for every package

I fundamentally disagree with this being an issue. Each package might be differently configured, and that is why there is a nix file for each package, so that each package's special needs can be addressed. I think that it is desirable for there to be this layer of dialogue between nix and a zig package's build script, which could advertise a rich array of options, of which target CPU and optimization mode are only scratching the surface.

> I just wanted to make sure if `-Dcpu=baseline` really is the right way to address this. Does this work when cross-compiling Zig packages with Nix?

I think a better way would be accessing the desired target architecture, operating system along with minimum/maximum OS version, and ABI, along with potentially the glibc version, from nix, and then specifying these via the standard `-Dtarget` option. I'm happy to assist in getting this working.

I mentioned this over in #214440, but I'll say it again here: Consider that, while it is crucial for zig to use the baseline CPU when zig is being used by nix to build nix packages for binary distributions, another important use case is **nix users directly using the zig binary provided by nix to develop their own upstream projects**. Please, let us not have a repeat of #18995.

BTW I have been a happy NixOS user for many years now. I'm available to discuss this further here as well as `#nixos` on libera.
