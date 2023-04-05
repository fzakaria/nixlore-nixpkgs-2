From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:39:31 +0000
Message-ID: <224848.rc1158938366@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158938366
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?
> +    "-DCUDA_ARCH=${builtins.toString cudaArch}"
> +  ];
> +
> +  installPhase = ''
> +    install -Dm644 libxmrig-cuda.so $out/lib/libxmrig-cuda.so
> +  '';
> +}

We'll also need a `meta` block, including package description, license, a list of maintainers (ideally, you would add yourself to `maintainers/maintainers-list.nix`, and include yourself as this package's maintainer. I think you can include `linux` or just `x86_64-linux` as `platforms`.

I think https://github.com/nix-community/nix-init is by far the easiest way to bootstrap these

Cf. https://nixos.org/manual/nixpkgs/unstable/#chap-meta for general reference
