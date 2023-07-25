From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 25 Jul 2023 20:39:23 +0000
Message-ID: <240498.rc1274098250@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1274098250
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -30,7 +63,16 @@ in
> [...]
> +        # need from the package. CMake requires:
> +        # - the cuda_runtime.h header, which is in the dev output
> +        # - the dynamic library, which is in the lib output
> +        # - the static library, which is in the static output
> +        cudartRootInclude = "${final.cuda_cudart.dev}";
> +        cudartRootLib = "${final.cuda_cudart.lib}";
> +        cudartRootStatic = "${final.cuda_cudart.static}";
> +      };

@SomeoneSerge I had to replace the usage of `getDev` you had here previously because, unlike other `dev` outputs, the `dev` output of CUDA redist packages does NOT include a dependency on `out`. The hook would fail to find libraries in the `lib` folder under the path given by `getDev` (since our `dev` output does not include libraries).
