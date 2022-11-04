From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 19:13:42 +0000
Message-ID: <189977.rc1014386366@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014386366
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +      mkdir -p $out/lib/cmake/SwiftSystem
> +      export staticLibExt="${stdenv.hostPlatform.extensions.staticLibrary}"
> +      export swiftOs="${swiftOs}"
> +      substituteAll ${./cmake-glue/SwiftSystemConfig.cmake} $out/lib/cmake/SwiftSystem/SwiftSystemConfig.cmake
> +    ''
> +      + lib.optionalString (!stdenv.isDarwin) ''
> +        # The cmake rules apparently only use the Darwin install convention.
> +        # Fix up the installation so to module can be found on non-Darwin.

```suggestion
        # Fix up the installation so the module can be found on non-Darwin.
```
