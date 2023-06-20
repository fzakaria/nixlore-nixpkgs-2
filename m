From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 20 Jun 2023 02:27:40 +0000
Message-ID: <238622.rc1234665477@nixpkgs.nixlore.dev>
In-Reply-To: <238622.patch.8284735aef3c@nixpkgs.nixlore.dev>
References: <238622@nixpkgs.nixlore.dev> <238622.patch.8284735aef3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238622#discussion_r1234665477
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
> @@ -1,14 +1,18 @@
> [...]
> +, glfw3
> +, freeimage
>  }:
> -
> -stdenv.mkDerivation rec {
> +let
> +  stdenv = cudaPackages.backendStdenv;
> +in stdenv.mkDerivation rec {

```suggestion
cudaPackages.backendStdenv.mkDerivation rec {
```
