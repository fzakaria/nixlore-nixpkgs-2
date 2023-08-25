From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Fri, 25 Aug 2023 03:35:47 +0000
Message-ID: <240498.rc1305093039@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1304382151@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1304382151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1305093039
X-GitHub-Login: ConnorBaker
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

Fixed in 99c86613630724dd9e4970e356e7b7fb191241b1

```console
$ for version in 1{1_{4,5,6,7,8},2_{0,1,2}}; do echo "Building cudaPackages_$version.libcufile"; nix build --impure ".#cudaPackages_$version.libcufile" && echo "Success!" || echo "Failure :("; done
Building cudaPackages_11_4.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
Building cudaPackages_11_5.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
Building cudaPackages_11_6.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
Building cudaPackages_11_7.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
Building cudaPackages_11_8.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
Building cudaPackages_12_0.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
Building cudaPackages_12_1.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
Building cudaPackages_12_2.libcufile
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
Success!
```
