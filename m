From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sat, 16 Apr 2022 00:54:06 +0000
Message-ID: <168748.rc851566485@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851566485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +22,48 @@
> [...]
> -in stdenv.mkDerivation {
> -  name = "cudatoolkit-${cudatoolkit.majorVersion}-cudnn-${version}";
> +
> +  useRedist = libcublas != null;
> +  cudaDeps = if useRedist then [ libcublas ] else [ cudatoolkit ];
> +in
> +stdenv.mkDerivation {
> +  name = "cudatoolkit-${cudaMajorVersion}-cudnn-${version}";

```suggestion
  pname = "cudatoolkit-${cudaMajorVersion}-cudnn";
  inherit version;
```
