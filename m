From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 22:26:18 +0000
Message-ID: <240433.rc1248319957@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1247924186@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1247924186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248319957
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
> @@ -21,29 +21,38 @@ stdenv.mkDerivation {
> [...]
> +    ./0006-System-CF-framework-compatibility.patch
> +    # Link against the nixpkgs ICU instead of using Apple’s vendored version.
> +    ./0007-Use-nixpkgs-icu.patch
> +    # Don’t link against libcurl. This breaks a cycle between CF and curl, which depends on CF via
> +    # and the SystemConfiguration framework to support NAT64.
> +    # This is safe because the symbols provided in CFURLSessionInterface are not provided by the
> +    # system CoreFoundation. They are meant to be used by the implementation of `NSURLSession` in
> +    # Swift Foundation, which is not built (nor should it be due to incompatibilities) on Darwin.

> The [Swift Foundation](https://github.com/apple/swift-foundation) is here. If it would help clarify the comment, I can refer to “swift-corelibs-foundation” instead to distinguish the two versions.

I think this would be helpful; I assumed "Swift Foundation" was referring to that rewrite (hence my comment).
