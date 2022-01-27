From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DPDK improvements
Date: Thu, 27 Jan 2022 03:57:39 +0000
Message-ID: <156790.rc793234499@nixpkgs.nixlore.dev>
In-Reply-To: <156790.patch.5aa4697af410@nixpkgs.nixlore.dev>
References: <156790@nixpkgs.nixlore.dev> <156790.patch.5aa4697af410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156790#discussion_r793234499
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -59,30 +65,28 @@ in stdenv.mkDerivation rec {
>    ++ lib.optional (!shared) "-Ddefault_library=static"
>    ++ lib.optional stdenv.isx86_64 "-Dmachine=nehalem"
>    ++ lib.optional stdenv.isAarch64 "-Dmachine=generic"
> -  ++ lib.optional mod "-Dkernel_dir=${placeholder "kmod"}/lib/modules/${kernel.modDirVersion}"
> +  ++ lib.optionals mod [
> +    "-Dkernel_dir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "-Dkernel_install_dir=${placeholder "kmod"}/lib/modules/${kernel.modDirVersion}"

I am getting this error in basically all kernel module builds:

```
error: builder for '/nix/store/87vb4bahw9fpm0mzb796bgp8rnf7z1si-dpdk-21.11-5.4.173.drv' failed with exit code 1;
       last 10 log lines:
       > The Meson build system
       > Version: 0.60.3
       > Source dir: /build/dpdk-21.11
       > Build dir: /build/dpdk-21.11/build
       > Build type: native build
       > Program cat found: YES (/nix/store/vizjhz04x6xl57x2vrpqa52j8q6rkjfh-coreutils-9.0/bin/cat)
       >
       > meson.build:4:0: ERROR: Unknown options: "kernel_install_dir"
       >
       > A full log can be found at /build/dpdk-21.11/build/meson-logs/meson-log.txt
```

Should be reproducible by simply running nixpkgs-review on this pr.
