From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:14:56 +0000
Message-ID: <225661.rc1164660925@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164589041@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164589041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164660925
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
> @@ -1,17 +1,27 @@
> [...]
> +
> +      # This option is for clang's libcxx, but we (ab)use it for gcc's libstdc++.
> +      # Note that libstdc++ maintains forward-compatibility: if we load a newer
> +      # libstdc++ into the process, we can still use libraries built against an
> +      # older libstdc++. This, in practice, means that we should use libstdc++ from
> +      # the same stdenv that the rest of nixpkgs uses.
> +      # We currently do not try to support anything other than gcc and linux.
> +      libcxx = nixpkgsCompatibleLibstdcxx;

> Unfortunately I don't think libcxx here has the semantics you're looking for.

Yes, I was almost sure about that when I added the original line

> nixpkgsCompatibleLibstdcxx is added to propagatedDeps but I think that's it

Indeed! And by sheer accident this has been sufficient for most of our broken cuda packages. This is why took a blind eye on the obvious erroneousness of the current "approach" and hastily merged https://github.com/NixOS/nixpkgs/pull/223664

I think it shouldn't be hard, though, to develop this into a correctly working stdenv while keeping all of the interfaces intact

> Even if nixpkgsCompatibleLibstdcxx.isLLVM were present and true this wouldn't work as intended; this logic ... is specific to clang

I suspected so. Again, effectively we've only relied on the propagated build inputs so far, but we definitely should keep it this way for long

> Unfortunately I don't think cc-wrapper as it exists today has the right knobs to support this use case

I was afraid of that. I think it would make sense to extend cc-wrapper for our use-case

> Here's a quick PoC ... https://github.com/NixOS/nixpkgs/commit/dc6a8f9f7912363577e11520bafa040c0db14359

Oh wow, thank you so much! I think this is exactly the direction we should be heading in!

> With the PR as it exists right now, such binaries are still linked against libstdc++ from backendStdenv.cc.cc

Thankfully, `backendStdenv.cc.cc` does not really link to its `.lib` and happily picks up any libstdc++ we put in downstream package's `buildInputs`... unless they are built with Bazel

But, as I admit above, this behaviour is accidental and we must not rely on it
