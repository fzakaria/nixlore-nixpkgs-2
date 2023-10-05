From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Thu, 05 Oct 2023 17:42:05 +0000
Message-ID: <212119.rc1347776658@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1347410251@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1347410251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1347776658
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    export SANDBOX=1
> +    export OUT_DIR=$(pwd)
> +    export VMLINUX_DIR=${vmlinux-headers}
> +    export BPFTOOL_DIR=${bpftool}
> +    cd ${cargoRoot}

> > Are you sure this is needed? I thought `cargoRoot` is a known attribute used by `buildRustPackage`.
> 
> It's under a [monorepo](https://github.com/eunomia-bpf/eunomia-bpf/tree/master/compiler) so it indeed needs to specify `cargoRoot`.

Solved by setting `sourceRoot`.
