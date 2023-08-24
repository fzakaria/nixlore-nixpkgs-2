From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 24 Aug 2023 13:59:20 +0000
Message-ID: <240498.rc1304382151@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1304382151
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -10,60 +11,92 @@ in
> [...]
>      ];
>      # libcuda needs to be resolved during runtime
> -    autoPatchelfIgnoreMissingDeps = true;
> +    autoPatchelfIgnoreMissingDeps =
> +      ["libcuda.so.1"]
> +      # From 12.0 and on, libcufile depends on itself for some reason.
> +      ++ lib.optionals (cudaVersionAtLeast "12.0") [
> +        "libcufile.so.0"

Is that an issue? We are adding `$ORIGIN` to the runpaths: https://github.com/NixOS/nixpkgs/blob/885eb7da189344b3186ecba903f6b61ed064c1ab/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix#L45-L47
