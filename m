From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Tue, 21 Dec 2021 02:02:40 +0000
Message-ID: <150655.c998407330@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-998407330
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers does anyone have any context or opinions on which of the three options we should go for? They all affect more than just bazel, and that makes sense, since the issue we're hitting with bazel here is that bazel is assuming that if you're using gcc or clang on darwin it's going to be the ones from Xcode, an assumption that a lot of other tools and upstream build definitions are likely to make.

1.  Add the logic to switch c++ or not based on the file extension in `cc-wrapper.sh` next to the logic that switches based on the binary name: https://github.com/NixOS/nixpkgs/blob/34168e58d1b9c269f376f3d0b5ca850851feb2a6/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L28
    - Pro: next to the existing logic that handles similar things.
    - Con: it's a darwin specific thing in a codepath that is used on Linux as well.
        - Counterpoint: the binary name logic is also darwin specific and it's there too: https://github.com/NixOS/nixpkgs/pull/6254
2. Add a new darwin specific wrapper in `clang` and `clang-unwrapped` for this.
    - Pro: isolated to darwin codepaths
3. Add a wrapper for this in `toolchains.nix`: https://github.com/NixOS/nixpkgs/blob/5a422e169b2d0ee7435f1d16364d2f9f0425b23a/pkgs/development/tools/xcbuild/toolchains.nix
    - Pro: isolated to darwin codepaths
    - Pro: aligned with user expectations that `xcodebuild` and its toolchains are compatible with upstream Xcode provided binaries
    - Pro: allows us to easily add `gcc` and `g++` wrappers that forward to `clang` and `clang++` respectively.
    - Con: more complex user interface, results in three different clang variants that all behave differently.
