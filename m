From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.zfs is broken
Date: Tue, 24 May 2022 13:11:33 +0000
Message-ID: <143872.c1135906343@nixpkgs.nixlore.dev>
In-Reply-To: <143872@nixpkgs.nixlore.dev>
References: <143872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143872#issuecomment-1135906343
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, I was affected while cross compiling the bootable armv7l image for rpi 3B+. liburing was failing with
> 
> ```
> rror: builder for '/nix/store/9y48v9580crkiyhiscz8q1qg34wkrixw-liburing-armv7l-unknown-linux-gnueabihf-2.1.drv' failed with exit code 2;
>        last 10 log lines:
>        >      CC sqpoll-exit-hang
>        >      CC sqpoll-cancel-hang
>        > sqpoll-cancel-hang.c: In function 'main':
>        > sqpoll-cancel-hang.c:138:13: error: '__NR_mmap' undeclared (first use in this function)
>        >   138 |     syscall(__NR_mmap, 0x20000000ul, 0x1000000ul, 7ul, 0x32ul, -1, 0ul);
>        >       |             ^~~~~~~~~
>        > sqpoll-cancel-hang.c:138:13: note: each undeclared identifier is reported only once for each function it appears in
>        > make[1]: *** [Makefile:162: sqpoll-cancel-hang] Error 1
>        > make[1]: Leaving directory '/build/liburing/test'
>        > make: *** [Makefile:13: all] Error 2
> ```
> 
> A minimal flake for reproducing the issue
> 
> ```
> {
>   description = "Build image";
> 
>   inputs = {
>     nixpkgs.url = "github:nixos/nixpkgs/nixos-21.11";
>   };
> 
>   outputs = { self, nixpkgs }: rec {
>     nixosConfigurations.rpi3 = nixpkgs.lib.nixosSystem {
>       system = "aarch64-linux";
>       modules = [
>         "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix"
>         {
>           nixpkgs.config.allowUnsupportedSystem = true;
>           nixpkgs.crossSystem.system = "armv7l-linux";
>           boot.kernelParams = [
>             "console=ttyS1,115200n8"
>           ];
>         }
>       ];
>     };
>     images.rpi3 = nixosConfigurations.rpi3.config.system.build.sdImage;
>   };
> }
> ```

please switch to the unstable channel, the issue is fixed there and cross-compilation is usually in the best health there
