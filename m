From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nullfs: init at 0.3
Date: Tue, 30 Mar 2021 10:54:29 +0000
Message-ID: <117955.rc603991552@nixpkgs.nixlore.dev>
In-Reply-To: <117955.rc603896211@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev> <117955.rc603896211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955#discussion_r603991552
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +  buildPhase = ''
> +    # workaround for 'permission denied' with M="$src"
> +    mkdir "$out"
> +    cp -r "$src" "$out/build"
> +    chmod +w "$out/build"
> +    make -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" modules
> +  '';

i used `buildPhase` and `make -C ...` to replace the broken makefile
https://github.com/abbbi/nullfsvfs/blob/master/Makefile
cos there is no way to set the kernel version

edit: done breBuild
