From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 08:52:29 +0000
Message-ID: <217585.rc1121363604@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121229900@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121229900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121363604
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16103,7 +16103,10 @@ with pkgs;
>    };
>    swiPrologWithGui = swiProlog.override { withGui = true; };
>  
> -  tbb = callPackage ../development/libraries/tbb { };
> +  tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
> +  tbb_2021_8 = callPackage ../development/libraries/tbb { };
> +  # many packages fail with latest version, so they need to be updated one-by-one
> +  tbb = tbb_2020_3;

> So far i understand that when we have 2 libraries, that use the two versions of tbb and one package that use these two libraries, we will have issues. So i would try to update as much as possible and test the program. I guess in case of an issue, they will not even start?

Yeah, if a single address space loads multiple library versions there will likely be troubles. It's hard to say how those will manifest. At least you will get an early crash. At worst it will not crash at all and will corrupt your data. The typical problem is when data structure is constructed in one library version and processed in another. I usually use `lddtree -a` on a binary to see if there are multiple versions of a library loaded together.

> How does this contradict the feature of Nix to be able to have multiple versions of libraries on the same system? Why is it different here than with other dependencies? I guess it would also not be possible to have multiple glibc? I hope such limitations of Nix are documented somewhere.

You can have multiple versions of `glibc` as long as you guarantee that a single address space (a single process) does not load two versions of `glibc` at the same time. `nixpkgs` tries very hard to do it by defining a single `glibc` package used everywhere (except the bootstrap). That way as long as you don't mix `glibc` from different `nixpkgs` instances in a single derivation it should be mostly OK (mostly because there are some exceptions like `/run/opengl-driver` that expose a particular `glibc` version via shared plugin, https://github.com/nixpkgs-architecture/issues/issues/15).

Mixing and matching final binaries from different `nixpkgs` version normally is safer as each of them usually uses their consistent (either disjoint or identical) closure of shared libraries and configs. There are still creative ways of breaking them like incompatible configs in `/etc/` or through other non-hermetic paths like plugins or incompatible database formats in `/var/.

The libraries are just a lot simpler to break if a single `nixpkgs` provides multiple versions of a library and uses different versions of a library in different subtrees of a package tree. `qt` (for example) tries to solve the mixing problem by using a package set that pin the whole set of `qt` libraries into a consistent set (`libsForQt5.callPackage` instead of `callPackage`). It's still a mess if your package want to use both `qt5` and `qt6` at the same time (directly or indirectly).

I suggest avoiding `one-by-one` phrasing: ` # many packages still fail with latest version`.
