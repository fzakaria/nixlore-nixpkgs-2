From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_4_hardened
Date: Mon, 29 May 2023 20:34:04 +0000
Message-ID: <233268.c1567494459@nixpkgs.nixlore.dev>
In-Reply-To: <233268@nixpkgs.nixlore.dev>
References: <233268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233268#issuecomment-1567494459
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that the build failure is *linuxKernel.kernels.linux_5_4_hardened.configfile*.

It seems that `pkgs/top-level/linux-kernels.nix` specifies that `linux_5_4_hardened` uses gcc10:
```nix
     linux_5_4_hardened = recurseIntoAttrs (hardenedPackagesFor kernels.linux_5_4 {
       stdenv = gcc10Stdenv;
       buildPackages = buildPackages // { stdenv = buildPackages.gcc10Stdenv; };
     });
```
but adding `echo ${buildPackages.stdenv.cc}` in https://github.com/NixOS/nixpkgs/blob/8ee5a6fcbf8d98936fe1a336ac21ef1f31d28310/pkgs/os-specific/linux/kernel/generic.nix#L150 outputs `/nix/store/7wkshj58fcsl1f3zyi67qsxgl1p8nki1-gcc-wrapper-12.2.0`.

There is definitely something off in these Nix expressions. I don't understand why the `configfile` derivation sees gcc12 rather than gcc10.
