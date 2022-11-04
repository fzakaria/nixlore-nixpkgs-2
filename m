From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 19:09:42 +0000
Message-ID: <189977.rc1014382217@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014382217
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +        # target on x86_64-darwin is too low. Harmless on non-Darwin.
> +        export MACOSX_DEPLOYMENT_TARGET=10.15.4
> +      '';
> +
> +    postInstall = (attrs.postInstall or "")
> +      + lib.optionalString stdenv.isDarwin ''
> +        # The install name of libraries is incorrectly set to lib/ (via our
> +        # CMake setup hook) instead of lib/swift/. This'd by easily fixed by

```suggestion
        # CMake setup hook) instead of lib/swift/. This'd be easily fixed by
```
