From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ch9344: init at 1.9
Date: Sat, 18 Mar 2023 06:25:44 +0000
Message-ID: <219911.rc1140952235@nixpkgs.nixlore.dev>
In-Reply-To: <219911.rc1139367787@nixpkgs.nixlore.dev>
References: <219911@nixpkgs.nixlore.dev> <219911.rc1139367787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219911#discussion_r1140952235
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  sourceRoot = "${src.name}/driver";
> +  hardeningDisable = [ "pic" ];
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  KERNELDIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +
> +  buildPhase = "make -C $KERNELDIR M=$(pwd) modules";

Removed `buildPhase` using the same techinque as in [`r8125`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/r8125/default.nix#L23-L30).
