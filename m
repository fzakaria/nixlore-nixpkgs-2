From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] swift: bootstrap using system stdlib
Date: Sun, 22 Jan 2023 02:57:28 +0000
Message-ID: <211908.rc1083382966@nixpkgs.nixlore.dev>
In-Reply-To: <211908.patch.7220d26ed5d2@nixpkgs.nixlore.dev>
References: <211908@nixpkgs.nixlore.dev> <211908.patch.7220d26ed5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211908#discussion_r1083382966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -395,17 +410,31 @@ in stdenv.mkDerivation {
> [...]
> +    # building. We have to remove it again after the main Swift build, or later
> +    # build steps may fail. (Specific case: Concurrency backdeploy uses the
> +    # Sendable protocol, which appears to not be present in the macOS 11 SDK.)
> +    OLD_NIX_SWIFTFLAGS_COMPILE="$NIX_SWIFTFLAGS_COMPILE"
> +    OLD_NIX_LDFLAGS="$NIX_LDFLAGS"
> +    export NIX_SWIFTFLAGS_COMPILE+=" -I ${appleSwiftCore}/lib/swift"
> +    export NIX_LDFLAGS+=" -L ${appleSwiftCore}/lib/swift"
> +    ''}

```suggestion
  '' + lib.optionalString stdenv.isDarwin ''
    # Add appleSwiftCore to the search paths. We can't simply add it to
    # buildInputs, because it is potentially an older stdlib than the one we're
    # building. We have to remove it again after the main Swift build, or later
    # build steps may fail. (Specific case: Concurrency backdeploy uses the
    # Sendable protocol, which appears to not be present in the macOS 11 SDK.)
    OLD_NIX_SWIFTFLAGS_COMPILE="$NIX_SWIFTFLAGS_COMPILE"
    OLD_NIX_LDFLAGS="$NIX_LDFLAGS"
    export NIX_SWIFTFLAGS_COMPILE+=" -I ${appleSwiftCore}/lib/swift"
    export NIX_LDFLAGS+=" -L ${appleSwiftCore}/lib/swift"
  '' + ''
```
