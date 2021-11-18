From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Thu, 18 Nov 2021 11:07:12 +0000
Message-ID: <142772.rc752135464@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r752135464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [ cmake ]
> +    ++ lib.optional targetPlatform.isDarwin fixDarwinDylibNames
> +    ++ lib.optional enableFortran gfortran
> +    ++ lib.optional enableOpenMp llvmPackages.openmp
> +    ++ lib.optional enablePython pythonPackages.python;
> +
> +  buildInputs = lib.optional enableCuda cudatoolkit
> +    ++ lib.optional enablePython [ pythonPackages.cython pythonPackages.numpy ];

```suggestion
    ++ lib.optionals enablePython [ pythonPackages.cython pythonPackages.numpy ];
```
