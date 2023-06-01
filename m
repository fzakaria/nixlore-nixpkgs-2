From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05]Build failure: uboot for riscv
Date: Thu, 01 Jun 2023 06:56:24 +0000
Message-ID: <235179.c1571465764@nixpkgs.nixlore.dev>
In-Reply-To: <235179@nixpkgs.nixlore.dev>
References: <235179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235179#issuecomment-1571465764
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please clone following Github repository
`https://github.com/tattvam/nix-polarfire.git`

and run `nix-build`

It compiles uboot and kernel for Microchip polarfire SoC successfully but when we comment following line in file _icicle-kit/default.nix_

`overlays = [ (self: super: { gcc = self.gcc11; }) ];`

it will throw the error.

If you see _nixpkgs/pkgs/misc/uboot/default.nix_ in 22.11, there was a patch to workaround it:
```
ubootQemuRiscv64Smode = buildUBoot {
    defconfig = "qemu-riscv64_smode_defconfig";
    extraPatches = [
      # https://patchwork.ozlabs.org/project/uboot/patch/20220128134713.2322800-1-alexandre.ghiti@canonical.com/
      (fetchpatch {
        url = "https://patchwork.ozlabs.org/series/283391/mbox/";
        sha256 = "sha256-V0jDpx6O4bFzuaOQejdrRnLiWb5LBTx47T0TZqNtMXk=";
      })
    ];
    extraMeta.platforms = ["riscv64-linux"];
    filesToInstall = ["u-boot.bin"];
  };
```
  
But now since this patch is merged in latest uboot so it compiles successfully on 23.05, but older uboot will not compile. A way to fix this is to force compilation to gcc11.
