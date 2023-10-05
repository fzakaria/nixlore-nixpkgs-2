From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 10:48:24 +0000
Message-ID: <258863.rc1347221727@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346420293@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346420293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347221727
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -64,28 +117,58 @@ in stdenv.mkDerivation rec {
> [...]
>                   -ftree-vectorize -funroll-loops -msse2 \
>                   -std=f2008 \
>                   -fopenmp -ftree-vectorize -funroll-loops \
> +                 -I${libint}/include ${lib.optionalString enableElpa "$(pkg-config --variable=fcflags elpa)"} \
> +                 -I${sirius}/include/sirius \
>                   -I${lib.getDev libxc}/include -I${lib.getDev libxsmm}/include \
> -                 -I${libint}/include ${lib.optionalString enableElpa "$(pkg-config --variable=fcflags elpa)"}
> +                 ${lib.strings.optionalString enableSSE41 "-msse4_1"} \

> Agreed, but I think this is the wrong place here. This should be fixed on another level, so that it becomes a more general valid solution. Adding this many gcc optimization flags to every package is not sustainable. I would remove them here and rather start the discussion of how to solve the problem properly on a nixpkgs wide basis.

Hm, I've no other idea where one would start such a discussion? On the discourse? I'm not sure if I understand the entirety of the problem. Basically cross-compiling sounds like a very good idea to me here and I'd rather see the cross compilation failures fixed. I see that the stdenv injection is more granular, but not cross-compiling seems more restrictive to me. Like failures if the build machine does not have AVX2 for example, no?

> The places where I have used these flags, I have only used them set configure/cmake flags, but not to directly set gcc flags.

Hm, fair enough. But CP2K has no configure and cmake, so there is no other mechanism than setting them directly?

> Adding this many gcc optimization flags to every package is not sustainable.

At least the HPC stuff, no? Even quite basic stuff such as Qt sets these flags. 
https://github.com/NixOS/nixpkgs/blob/c2de65438c7306cc6b8214d805ef657b8b5fcfa9/pkgs/development/libraries/qt-5/modules/qtbase.nix#L252 or openssl 
https://github.com/NixOS/nixpkgs/blob/3fd75f93ab155e6d9467e19d31d777b76ccd3183/pkgs/development/libraries/openssl/default.nix#L6
or some biology packages https://github.com/NixOS/nixpkgs/blob/c2de65438c7306cc6b8214d805ef657b8b5fcfa9/pkgs/applications/science/biology/kalign/default.nix#L8

All these flags are handled more or less automatically via the stdenv mechanism?

> It actually is not even that hacky. Moreover, this is the purpose of NixOS-QChem, to implement solutions quickly, that are not fully up nixpkgs standard.

Fair enough :slightly_smiling_face: :smile: 
I've removed them from CP2K for now

> The config.qchem.optArch solution is more granular, it only injects the gcc flags into the environment but does not require a rebuild of stdenv.

Yes, I see this point. But this is also possible with enabling the AVX flag manually without overriding the gcc arch on all packages.
