From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 14:20:34 +0000
Message-ID: <240433.rc1247924186@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.8bee297d1517@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.8bee297d1517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1247924186
X-GitHub-Login: uri-canva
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

The swift foundation readme says it can be built on macOS. Is there something in nixpkgs darwin that prevents it from being built? If so, wouldn't we want to resolve that so that it can be built?
