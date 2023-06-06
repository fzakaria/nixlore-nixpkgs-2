From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of some GUI apps when cudaSupport is enabled
Date: Tue, 06 Jun 2023 16:38:32 +0000
Message-ID: <234731.rc1219973343@nixpkgs.nixlore.dev>
In-Reply-To: <234731.patch.fe12b14ffdad@nixpkgs.nixlore.dev>
References: <234731@nixpkgs.nixlore.dev> <234731.patch.fe12b14ffdad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234731#discussion_r1219973343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
> @@ -63,7 +66,14 @@ mkDerivation rec {
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    doxygen
> +    extra-cmake-modules
> +    kdoctools
> +    wrapGAppsHook ] ++ lib.optionals cudaSupport (with cudaPackages; [
> +    cuda_nvcc
> +  ]);

```suggestion
    wrapGAppsHook
  ] ++ lib.optionals cudaSupport (with cudaPackages; [
    cuda_nvcc
  ]);
```
