From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 13:58:54 +0000
Message-ID: <189977.rc1022820087@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014378139@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014378139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022820087
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +      ++ lib.optionals stdenv.isDarwin [ DarwinTools ];
> +
> +    buildInputs = (attrs.buildInputs or [ ])
> +      ++ [ Foundation ];
> +
> +    postPatch = (attrs.postPatch or "")
> +      + lib.optionalString stdenv.isDarwin ''
> +        # On Darwin only, Swift uses arm64 as cpu arch.

These are all exceptions, unfortunately. The versions of `SwiftSupport.cmake` differ across repo's, and some do the wrong thing.

For XCTest, upstream assumes you use Xcode's (binary only) version on macOS, and installation on macOS is not officially supported. But we don't even have a way to fetch Xcode's binary version, so have to make it work with swift-corelibs-xctest.

For swiftpm, upstream builds don't actually perform any install steps using CMake. They only use CMake to build and link a bootstrap swiftpm together in the build tree, then build the final swiftpm using that. So again, we walk a less supported path by having separate derivations that each do an install.
