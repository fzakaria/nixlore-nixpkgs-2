From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:23:10 +0000
Message-ID: <225661.rc1164667416@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164589041@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164589041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164667416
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

> Depending on what the requirement here is (just a newer libstdc++? compiler builtins like libgcc_s too? etc) getting cc-wrapper to support this use case might make more sense than adding link options for the desired libstdc++ to packages in an ad-hoc way.

At this point, I think we only need to override what c++ stdlib gets written into runpaths of downstream derivations
