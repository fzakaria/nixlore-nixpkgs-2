From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Wed, 05 Apr 2023 16:14:14 +0000
Message-ID: <223664.rc1158738324@nixpkgs.nixlore.dev>
In-Reply-To: <223664.patch.13c47d64aa7b@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.patch.13c47d64aa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1158738324
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -25,17 +25,19 @@
> [...]
>    pname = "faiss";
>    version = "1.7.2";
>  
> -  inherit (cudaPackages) cudaFlags;
> +  inherit (cudaPackages) cudaFlags backendStdenv;
>    inherit (cudaFlags) cudaCapabilities dropDot;
>  
> +  stdenv = if cudaSupport then backendStdenv else inputs.stdenv;

@samuela look, this worked 😆 😅 

```python
import faiss
import zmq
```

works now.

So yeah, further on the roadmap is to add hooks for nvcc and FindCUDAToolkit.cmake, and rename this into `cudaStdenv`
