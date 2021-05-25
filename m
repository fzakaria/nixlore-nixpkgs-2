From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim-qt-unwrapped is not compiling
Date: Tue, 25 May 2021 13:41:01 +0000
Message-ID: <124198.c847880299@nixpkgs.nixlore.dev>
In-Reply-To: <124198@nixpkgs.nixlore.dev>
References: <124198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124198#issuecomment-847880299
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this other problem is related. Now I'm having this problem when I try to update my system:
> 
> 
> 
> ```bash
> 
> ❯ nix log /nix/store/9f6q91lh54764lsl8041g3sbyhkg9r2y-nix-ld.drv
> 
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> 
> unpacking sources
> 
> unpacking source archive /nix/store/hrqpv615j7sjhvmsh1azd9f2adfhkwrm-zlmxj2bjrhlraf2pfjhpiwm5sj3v78xq-source
> 
> source root is zlmxj2bjrhlraf2pfjhpiwm5sj3v78xq-source
> 
> @nix { "action": "setPhase", "phase": "patchPhase" }
> 
> patching sources
> 
> @nix { "action": "setPhase", "phase": "configurePhase" }
> 
> configuring
> 
> meson flags: --buildtype=plain         --libdir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/lib --libexecdir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/libexec         --bindir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/bin --sbindir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/sbin         --includedir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/include         --mandir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/share/man --infodir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/share/info         --localedir=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/a4l48pabmrgz9irqp6g0p3d1c0w4gx8g-nix-ld -Dnix-system=x86_64-linux 
> 
> [1mThe Meson build system[0m
> 
> Version: 0.57.1
> 
> Source dir: [1m/build/zlmxj2bjrhlraf2pfjhpiwm5sj3v78xq-source[0m
> 
> Build dir: [1m/build/zlmxj2bjrhlraf2pfjhpiwm5sj3v78xq-source/build[0m
> 
> Build type: [1mnative build[0m
> 
> Project name: [1mnix-ld[0m
> 
> Project version: [1m1[0m
> 
> C compiler for the host machine: [1mgcc[0m (gcc 10.3.0 "gcc (GCC) 10.3.0")
> 
> C linker for the host machine: [1mgcc[0m ld.bfd 2.35.1
> 
> Host machine cpu family: [1mx86_64[0m
> 
> Host machine cpu: [1mx86_64[0m
> 
> Compiler for C supports arguments -ffast-math: [1;32mYES[0m 
> 
> Compiler for C supports arguments -fno-common: [1;32mYES[0m 
> 
> Compiler for C supports arguments -fdiagnostics-show-option: [1;32mYES[0m 
> 
> Compiler for C supports arguments -fno-strict-aliasing: [1;32mYES[0m 
> 
> Compiler for C supports arguments -fvisibility=hidden: [1;32mYES[0m 
> 
> Compiler for C supports arguments -fcf-protection: [1;32mYES[0m 
> 
> Compiler for C supports arguments --param=ssp-buffer-size=4: [1;32mYES[0m 
> 
> Compiler for C supports link arguments -Wl,-z,relro: [1;32mYES[0m 
> 
> Compiler for C supports link arguments -Wl,-z,now: [1;32mYES[0m 
> 
> Compiler for C supports link arguments -Wl,--gc-sections: [1;32mYES[0m 
> 
> Compiler for C supports link arguments -fstack-protector: [1;32mYES[0m 
> 
> Configuring [1mconfig.h[0m using configuration
> 
> Checking for size of "[1mvoid *[0m" : 8
> 
> Program [1msh[0m found: [1;32mYES[0m (/nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/sh)
> 
> Build targets in project: [1m4[0m
> 
> 
> 
> Found ninja-1.10.2 at /nix/store/6gzaz26a84m4bn33f1zrnj4zwbnwc8cd-ninja-1.10.2/bin/ninja
> 
> meson: enabled parallel building
> 
> @nix { "action": "setPhase", "phase": "buildPhase" }
> 
> building
> 
> build flags: -j16 -l16
> 
> 
> 
> [0/8] Compiling C object nix-ld.p/src_nix-ld.c.o[Kninja: fatal: posix_spawn: No such file or directory
> 
> ```
> 
> 
> 
> The content of my `nix.conf`:
> 
> 
> 
> ```
> 
> # WARNING: this file is generated from the nix.* options in
> 
> # your NixOS configuration, typically
> 
> # /etc/nixos/configuration.nix.  Do not edit it!
> 
> build-users-group = nixbld
> 
> max-jobs = auto
> 
> cores = 0
> 
> sandbox = true
> 
> sandbox-paths = 
> 
> 
> 
> substituters = https://cache.nixos.org/
> 
> trusted-substituters = 
> 
> trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
> 
> auto-optimise-store = true
> 
> require-sigs = true
> 
> trusted-users = root thiago
> 
> allowed-users = *
> 
> builders =
> 
> 
> 
> system-features = nixos-test benchmark big-parallel kvm
> 
> sandbox-fallback = false
> 
> 
> 
> keep-outputs = true
> 
> keep-derivations = true
> 
> preallocate-contents = false
> 
> experimental-features = nix-command flakes
> 
> ```
> 
> 

Remove the `sandbox-paths =` line in your `nix.conf` and rebuild.
