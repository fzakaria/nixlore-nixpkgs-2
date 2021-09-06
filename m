From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] hip: init at 4.3.1
Date: Mon, 06 Sep 2021 16:39:08 +0000
Message-ID: <136445.rc703006611@nixpkgs.nixlore.dev>
In-Reply-To: <136445.patch.75125b85d0e7@nixpkgs.nixlore.dev>
References: <136445@nixpkgs.nixlore.dev> <136445.patch.75125b85d0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136445#discussion_r703006611
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +    repo = "HIP";
> +    rev = "rocm-${version}";
> +    sha256 = "sha256-dUdP32H0u6kVItS+VUE549vvxkV1mSN84HvyfeK2hEE=";
> +  };
> +
> +  # FIXME: https://github.com/ROCm-Developer-Tools/HIP/issues/2317
> +  postPatch = ''
> +    cp ${rocm-opencl-runtime.src}/amdocl/cl_vk_amd.hpp amdocl/

I don't have this fix in the nixos-rocm overlay, but 4.3.0 is building fine. Any idea?
