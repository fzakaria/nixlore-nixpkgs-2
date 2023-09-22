From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build in clang stdenv
Date: Fri, 22 Sep 2023 23:36:10 +0000
Message-ID: <216047.c1732127447@nixpkgs.nixlore.dev>
In-Reply-To: <216047@nixpkgs.nixlore.dev>
References: <216047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216047#issuecomment-1732127447
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possibility to get a nix-backed C++ toolchain for Bazel that uses the default `clang` is to generate it via Bazel-remote. We've been using this approach for quite some time now and it kind of "just works".

- Create an image with the C++ tooling you want. For instance, we're using this one: https://github.com/eomii/rules_ll/blob/main/rbe/image.nix
- Use bazel-remote to generate a `cc` toolchain config from the image: https://github.com/eomii/rules_ll/blob/main/devtools/rbe.nix
- Add this toolchain as the default `cc` toolchain in e.g. `.bazelrc` or by patching in some `cc_toolchain` override to `MODULE.bazel`/`WORKSPACE.bazel`.

This setup generates a cc toolchain config that uses tools from nixpkgs (like [this](https://github.com/eomii/rules_ll/blob/08abe7e7b8a0166e35ebce61fb722717b732d02b/rbe/default/cc/BUILD#L90)).

This exact approach is probably not what you'd  want in nixpkgs, but a similar approach might be possible. I think a nice solution could be a tool that does the same kind of toolchain autogeneration as `bazel-remote` but directly generates the cc toolchain configs from the nixpkgs inputs instead of using this roundabout way via container images.
