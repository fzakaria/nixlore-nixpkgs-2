From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 22:17:45 +0000
Message-ID: <240433.rc1248317007@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1247924186@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1247924186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248317007
X-GitHub-Login: reckenrode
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

It’s not that it can’t. It’s that it _shouldn’t_ be built. The Foundation provided by swift-corelibs-foundation is not fully compatible with the system Foundation. APIs are missing, work differently, or are buggy. It’s a major pain point for Swift on Linux. Darwin maintenance already has enough challenges. I would not want to add to them by using an incompatible Foundation implementation (especially if it’s done conditionally like CF is today).

However, it’s possible that we may be able to build its replacement in the future. The Swift project announced a while back that [Foundation is being rewritten in pure swift][rewrite], and Apple plans to ship it as the Foundation implementation in macOS. To maintain compatibility, Apple will include additional legacy APIs in its implementation beyond what Swift rewrite provides. If the source is released, we can build that to produce a compatible Foundation.

The [Swift Foundation][foundation-repo] is here. If it would help clarify the comment, I can refer to “swift-corelibs-foundation” instead to distinguish the two versions.

[rewrite]: https://www.swift.org/blog/future-of-foundation/
[foundation-repo]: https://github.com/apple/swift-foundation
