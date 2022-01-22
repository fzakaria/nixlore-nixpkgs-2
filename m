From: "r2r-dev" <r2r-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_5: init at 5.0.0
Date: Sat, 22 Jan 2022 16:58:36 +0000
Message-ID: <156110.rc790161374@nixpkgs.nixlore.dev>
In-Reply-To: <156110.rc790127789@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev> <156110.rc790127789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110#discussion_r790161374
X-GitHub-Login: r2r-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
> @@ -0,0 +1,648 @@
> [...]
> +      # https://github.com/NixOS/nixpkgs/pull/41589
> +      export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem ${lib.getDev libcxx}/include/c++/v1"
> +
> +      # don't use system installed Xcode to run clang, use Nix clang instead
> +      sed -i -E "s;/usr/bin/xcrun (--sdk macosx )?clang;${stdenv.cc}/bin/clang $NIX_CFLAGS_COMPILE $(bazelLinkFlags) -framework CoreFoundation;g" \
> +        scripts/bootstrap/compile.sh \
> +        src/tools/xcode/realpath/BUILD \
> +        src/tools/xcode/stdredirect/BUILD \

Regarding build failures. I suspect it might be caused by one of the following changes:
https://github.com/bazelbuild/bazel/pull/14351
https://github.com/bazelbuild/bazel/pull/14181

I prepared a fix for these on a separate branch. Testing it now...
