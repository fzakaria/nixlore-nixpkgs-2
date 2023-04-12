From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 22:36:57 +0000
Message-ID: <225661.rc1164724293@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164589041@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164589041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164724293
X-GitHub-Login: rrbutani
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


> And by sheer accident this has been sufficient for most of our broken cuda packages. This is why took a blind eye on the obvious erroneousness of the current "approach" and hastily merged #223664
 
> I think it shouldn't be hard, though, to develop this into a correctly working stdenv while keeping all of the interfaces intact 
 
> I think it would make sense to extend cc-wrapper for our use-case

> But, as I admit above, this behaviour is accidental and we must not rely on it

Ah okay, thanks for clarifying; this is good to hear 🙂
