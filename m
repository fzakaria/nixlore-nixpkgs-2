From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Fri, 09 Aug 2024 05:40:11 +0000
Message-ID: <144170.c2277188996@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-2277188996
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is there a need to specify an absolute path for `CMAKE_INSTALL_XXDIR` in Nix? Are the `include` and `lib` paths ever completely separated from each other on the filesystem?

Yes, that is the reason.  Here is an example from another package:
```
-DCMAKE_INSTALL_INCLUDEDIR=/nix/store/phdxb9322csfsy113naiqm04ajdrrpwx-jsoncpp-1.9.5-dev/include
-DCMAKE_INSTALL_PREFIX=/nix/store/14av31ps0jh9m1lwx949azzc4a611bsh-jsoncpp-1.9.5
```
> My understanding is that Nix installs every package version in its own 'store' based on the package hash/name/version (like `/nix/store/bq106wng1cqk8r4y1y7yh5h7cz49jxpv-libyaml-cpp-0.7.0/`)

Not just one store path – with [multiple outputs](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output) one package can have multiple store paths. This allows Nix to treat parts of a package that are large and used in different context  (e.g. headers, docs) independently, while preserving the simple dependency heuristic of grepping for hash in the build output. The main benefit is not having to install aforementioned development files at runtime, when they are not used.

> And if so, isn't there a relative form that would achieve the same result?
> \[…\] so wouldn't a path relative to the (absolute) `${prefix}` also work?

Unfortunately, no:

1. Nix requires dependency relation to form a sort of directed acyclic graph (no loops allowed except for self-loops) .
2. We would need `dev` output (containing e.g. headers, `pkg-config` file and `*Config.cmake` files)  to depend on `out` output (containing the shared library), not the other way around.
    - Otherwise you could not have `out` without `dev` at runtime.
3. CMake does base relative paths on `CMAKE_INSTALL_PREFIX` so that needs to be absolute.
    - But because of (2), we would want something like ~~`-DCMAKE_INSTALL_PREFIX=${CMAKE_INCLUDE_DIR}/../../14a`v31ps0jh9m1lwx949azzc4a611bsh-jsoncpp-1.9.5`~~ but that is not really possible.
4. In fact, `GNUInstallDirs` does not have the concept of `pkgconfigdir` so we are moving the `.pc` files to `dev` output ourselves, without the knowledge of CMake.
    - To make the relative paths work properly, we would need CMake gain native support for multiple prefixes and options to specify expected dependency relation between them. This would be a moderately complex change in and of itself, from which only few projects like Nix and Guix would benefit. And even if we convinced CMake maintainers this is worthwhile and implemented that, we would need wait for the CMake version to be widely available, and then port all CMake-based projects to it. That looks to me like at least a decade of work, when some projects are still struggling to use CMake 3 features.

Alternately, we could implement it as a third-party module and promote using that. This is actually what I did with the [join_paths](https://gitlab.kitware.com/cmake/cmake/-/issues/19568) since, until recently, there was no such function in CMake. Thankfully CMake ≥ 3.20 contains [path relativization function](https://cmake.org/cmake/help/latest/command/cmake_path.html#relative-path). But it would be much larger beast not based on any existing standard and thus significantly harder to push.

> The documentation specifically says that absolute paths are allowed, but discouraged because it does not work with other CMake features:

Right – but those features are irrelevant for us. We already know prefix at configure time and do not use `cpack`. Whereas absolute `CMAKE_INCLUDE_DIR` solves an issue for us.

> To be clear, I do not particularly care about what is in the pkg-config file. My issue is with the **CMake install prefix** (eg `<lib>Config.cmake`), which are supposed to be fully relocatable. Does Nix care about these at all, or is pkg-config always used?

Some packages in Nixpkgs do indeed use `*Config.cmake` files to find the package headers and shared libraries.

But I think most people have currently given up on relocatability since that does not work in practice for most packages anyway:

- Most packages are dynamically linked with some other package. This is achieved by providing the paths to dependencies in `DT_RUNPATH` ELF entry.
  - This, at least, would be feasible to make relocatable by making other Nix store paths in the entry relative to `$ORIGIN`.
- Many projects already hardcode paths to e.g. `datadir`.
- There is often no way (or at least not a portable one) to get current path to the resource being executed, which makes using relative paths impossible.
- Relocatability is easy when you have one thing. Splitting a package into multiple outputs is requires you to relocate two things, which makes it less practical.

Don’t get me wrong, full relocatability would be nice since it would allow us to relocate `/nix/store` itself, which is desirable for users that do not have write permissions to `/` but I am afraid achieving it would require ecosystem-wide toolchain changes for which there are currently no resources.
