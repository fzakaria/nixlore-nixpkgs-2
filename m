From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce a bazel-wrapper
Date: Thu, 13 Apr 2023 19:00:49 +0000
Message-ID: <226049.c1507473250@nixpkgs.nixlore.dev>
In-Reply-To: <226049@nixpkgs.nixlore.dev>
References: <226049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226049#issuecomment-1507473250
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Upon rereading my post I realized that I was rather imprecise, apoligies 😅

> Are you referring to accommodating remote builds (if I understood https://github.com/NixOS/nixpkgs/issues/225074#issuecomment-1499802768 correctly, "execution" is the Bazel term for a build) using Bazel, rather than Nix?

Yes. Bazel. Remote execution in bazel is when you invoke Bazel locally, but use a remote server to run the actual build. E.g. you have a laptop but want to use a an 80 core machine in the cloud to speed up the build. Such setups look roughly like this:

![image](https://user-images.githubusercontent.com/28633256/231850464-fbdfa964-96b6-4811-beeb-9e234fb57770.png)

Note that noone runs any build locally since the remote executors need to be *exactly* the same to be able to reuse the shared build cache.

But nix is already reproducible. It is *so* reproducible, that it is possible to recreate the build environment of the remote executor locally. This makes setups like these possible:

![image](https://user-images.githubusercontent.com/28633256/231851172-6e15ac1d-0700-4d48-9754-41966055f040.png)

This is an extreme example and has some security implications, but it essentially means that you *could* build your project locally once, push the artifacts to the remote cache and then have someone else reuse that same cache without the need for intermediary remote executors.

Bazel has a new, highly experimental feature called *build without bytes* where you wouldn't even need to download the entire artifact cache anymore but just the leaves of the subgraph you want to rebuild.

All of this is a bit difficult to get working because every tool involved in the build process needs to be exactly reproducible. Not just the compiler, also things like archivers, the java version that Bazel runs on etc. *EVERYTHING* 😂

> That sounds interesting, I haven't heard of it! Do you know what is going to be the situation with substituting Nix-managed dependencies in place of ones pinned by Bazel with the introduction of bzlmod? There probably are different opinions, but I think that ideally we'd want Bazel respect the "dependency injection" workflow similar to that of CMake

I'm not entirely sure, but I think this could make it easier to get at least *some* hashes easier into nix. The bazel central registry already stores repos and hashes in a way that are fairly similar to those json files currently used in nix. For instance, this: https://github.com/bazelbuild/bazel-central-registry/blob/main/modules/fmt/9.1.0/source.json

I could imagine that crawling bazel registries is easier to maintain than manually keeping up with those hashes.

> What I fail to grasp is what the bazel-wrapper for Bazel to be run within Nix builds should do?

I'm thinking something rougly like this:

```nix
bazel = wrapBazelWith {
    bazel = pkgs.bazel; # Or some custom built bazel
    ccToolchain = pkgs.stdenv;  # or cudaPackages.stdenv, or llvmPackages.stdenv
    javaToolchain = pkgs.somejavasetup;
    ...
    };
  };
```

Then this Bazel could be passed to e.g. `pkgs.dockerTools.buildLayeredImage.contents` and a flake's `devShells.default.packages`. It also might simplify `pkgs.buildBazelPackage` by decoupling the environment and build process.

Something like this is already somewhat possible by e.g overriding the `pkgs.bazel` package. But then we can't reuse the already cached default `pkgs.bazel`. `pkgs.buildBazelPackage` already implements environment configuration for the Bazel build but doesn't decouple the Bazel build environment from the build invocation. (I might just be using those tools wrong though, so I'm also not sure whether a `bazel-wrapper` is actually a good idea 😅).

EDIT: We already have the RBE setup without remote executors seemingly working, but its very fragile and it'll take some time and further testing until I can push this to GitHub.
