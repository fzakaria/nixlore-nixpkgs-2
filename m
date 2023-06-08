From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 13:53:11 +0000
Message-ID: <235024.rc1223076495@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1222639316@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1222639316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1223076495
X-GitHub-Login: de11n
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

DCGM's build expects all 3. I did spend a bit of time trying to remove the multiple dependencies, but it would require a much more invasive change to DCGM's build and the patch would be rather large. I didn't want to have to maintain a fork of their build system just to minimize build closure.
