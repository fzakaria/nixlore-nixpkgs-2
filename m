From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Introduce a bazel-wrapper
Date: Thu, 13 Apr 2023 17:43:56 +0000
Message-ID: <226049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226049
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We already have `pkgs.buildBazelPackage` to build bazel packages. This can often simplify building a package, but it's a rather high-level wrapper and doesn't account for situations where we would want to build toolchains around Bazel. This wrapper can also get tricky to use for packages with complex setups like Python/GPU packages where downstream projects tend to use custom `rules_cc` setups to get CUDA, ROCm etc working. `buildBazelPackage` also seems to be rather incompatible with remote execution.

The upcoming Bazel 7 will deprecate the WORKSPACE setups that most users are still used to. It will be superceded by bzlmod, a new package management system that rather similar to Nix Flakes.

All of this makes me think that we are lacking a lower-level wrapper for Bazel, similar to the `cc-wrapper`, that provides lower-level control over the toolchains and environments that are passed to Bazel invocations.

## Technical details

Some notes:

Here is what Bazel needs to run:

- A C++ toolchain. A C toolchain is not enough, except if you statically link libc++ into its subtools.
- A Java runtime.
- findutils, gnutar and coreutils.

So essentially we should be more or less fine with a C++ stdenv and Java.

In multilayered container images Bazel also needs:

- A user, e.g. `pkgs.fakeNss`
- A temporary directory (`mkdir -m 0777 tmp`)
- A certificate authority, e.g. `pkgs.cacert`

## Related projects

Our use case at @eomii and for users of [rules_ll](https://github.com/eomii/rules_ll) is cache interoperability between remote execution docker images built with nix and local nix development environments. We can't use regular RBE images because they are too slow moving to reliably build upstream LLVM. Standard RBE images are also irreproducible unnecessarily bloated.

We are building the LLVM project and the ROCm/HIP stack many times per day and any build time improvements are worth it for us. So far, experiments have shown us something more along the lines of "infinity" improvements due to essentially completely skipping builds.

I believe this could also be interesting for tweag and users of [rules_nixpkgs](https://github.com/tweag/rules_nixpkgs). Maybe @aherrmann, can comment on this. I've seen that `rules_nixpkgs_cc_toolchain` already interoperates with the nix stdenv. Do you think a `bazel-wrapper` could yield any benefits? (Ah and as side note - does your cc toolchain work with RBE? In our experiments we've generated cc toolchain configs with the [bazel-toolchains](https://github.com/bazelbuild/bazel-toolchains) tools so far, but I suspect that your implementation might actually fit our usecase better.)

---

If it turns out that a `bazel-wrapper` is actually a useful idea, I'd be happy to implement it. @jaroeichler might also be interested in helping out with an implementation.

cc @rrbutani @SomeoneSerge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226049
