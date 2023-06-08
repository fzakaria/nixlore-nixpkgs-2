From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 14:23:34 +0000
Message-ID: <235024.rc1223119718@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1222639316@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1222639316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1223119718
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    owner = "NVIDIA";
> +    repo = "DCGM";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-OXqXkP2ZUNPzafGIgJ0MKa39xB84keVFFYl+JsHgnks=";
> +  };
> +
> +  # Add our paths to the CUDA paths so FindCuda.cmake can find them.
> +  EXTRA_CUDA_PATHS = lib.strings.concatMapStringsSep "\n" mkAppendCudaPaths cudaToolkits;

It does look like that would be difficult to untangle, I thought it might be possible to substitute at use but `FindCMake` hardcodes the 3 versions to load.

Depending on how these proxies are linked it might be possible to make them use `cudaPackages.libcublas` instead of the full toolkit and cut down on the closure size.
