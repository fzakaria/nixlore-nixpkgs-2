From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 23:18:07 +0000
Message-ID: <240433.rc1248334895@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1248310140@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1248310140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248334895
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
> @@ -21,29 +21,38 @@ stdenv.mkDerivation {
> [...]
> +    ./0005-Fix-framework-installation-path.patch
> +    # Build a framework that matches the contents of the system CoreFoundation. This patch adds
> +    # versioning and drops the prefix and suffix, so the dynamic library is named `CoreFoundation`
> +    # instead of `libCoreFoundation.dylib`.
> +    ./0006-System-CF-framework-compatibility.patch
> +    # Link against the nixpkgs ICU instead of using Apple’s vendored version.
> +    ./0007-Use-nixpkgs-icu.patch
> +    # Don’t link against libcurl. This breaks a cycle between CF and curl, which depends on CF via

Good catch. I clarified and updated the comment.
