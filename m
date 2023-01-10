From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 10 Jan 2023 20:20:50 +0000
Message-ID: <207552.c1377800426@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1377800426
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's partially working now.  From what I can see the drivers in
/var/run/opengl now come from mesa 22.3, Wayland still doesn't work - as
expected, it complains that LLVM doesn't support the GPU.  The other
posts here suggests I need to use LLVM 15 to get it working.  I tried
this:

```
hardware.opengl.package = (staging.mesa.override { llvmPackages = pkgs.llvmPackages_git; }).drivers;
```

(Where pkgs is nixos-unstable.)

But building fails with this error:

```
these 11 derivations will be built:
  /nix/store/djg7hqgiwinnk5m7s2ll9zxvgdxnvccj-clang-unstable-2022-26-07.drv
  /nix/store/lzn83jsmycjbakly6ndfsgqflga1p2g2-compiler-rt-libc-unstable-2022-26-07.drv
  /nix/store/k6gm4ljvgqiffr90phj7drq5lwlk0zr8-clang-wrapper-unstable-2022-26-07.drv
  /nix/store/ybqcsb70vzsa0xklw4bjz00q6csxcf7k-rust-bindgen-unwrapped-0.61.0.drv
  /nix/store/fhq1ii4qm170pldfgn7garsc5sq3xk7v-rust-bindgen-0.61.0.drv
  /nix/store/pwmsh8mljyjzv1ql8zwfpb4qg39lp06w-mesa-22.3.2.drv
  /nix/store/21rimxydc53lsfpn7x9pac33cg4rq4hx-opengl-drivers.drv
  /nix/store/i8xxc0k75igxwhkbhfzdwfa03bqncnvg-nixos-tmpfiles.d.drv
  /nix/store/dxz7pap3w9fblq3hygjd1412dxzr3car-tmpfiles.d.drv
  /nix/store/ywzi0jqcvd4gh1mvrqrhcyj61x9102fb-etc.drv
  /nix/store/lja802dl57v324cbp4hsycjajcnla1np-nixos-system-uhyret-23.05pre440928.aa1d74709f5.drv
these 3 paths will be fetched (4.23 MiB download, 16.56 MiB unpacked):
  /nix/store/6giqp5sv3cd5x7kvn5fbqszzfvx6dd0a-cargo-check-hook.sh
  /nix/store/lwk776563z5jn5drkzrksnwnkbckzi68-cargo-1.66.0
  /nix/store/nbp4j2ri302pmkijnv9zppkd0db76cdc-cargo-build-hook.sh
building '/nix/store/djg7hqgiwinnk5m7s2ll9zxvgdxnvccj-clang-unstable-2022-26-07.drv'...
building '/nix/store/lzn83jsmycjbakly6ndfsgqflga1p2g2-compiler-rt-libc-unstable-2022-26-07.drv'...
copying path '/nix/store/lwk776563z5jn5drkzrksnwnkbckzi68-cargo-1.66.0' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/pzkmqhmvdxc21sspyz94fnw6119129k5-clang-src-unstable-2022-26-07
unpacking sources
unpacking source archive /nix/store/7xx9aiq0ykjvdap0hcb9rj142zhfl05g-compiler-rt-src-unstable-2022-26-07
source root is compiler-rt-src-unstable-2022-26-07/compiler-rt
patching sources
applying patch /nix/store/qvyl9jgm1a1mlix44qbsgrd1ipwciamk-X86-support-extension.patch
patching file lib/builtins/CMakeLists.txt
Hunk #2 succeeded at 727 with fuzz 2.
applying patch /nix/store/8z4wq03gvjdyvpldnrl7x1sy14qfk1pk-gnu-install-dirs.patch
patching file cmake/base-config-ix.cmake
applying patch /nix/store/x0137mdpq76zfp2xvn3ncawys2g4c93i-normalize-var.patch
patching file cmake/Modules/CompilerRTUtils.cmake
Hunk #1 succeeded at 392 with fuzz 2 (offset 90 lines).
applying patch /nix/store/dbapbg570sx4xsbp50s52azwh6agj40m-darwin-targetconditionals.patch
patching file lib/sanitizer_common/sanitizer_mac.cpp
Hunk #1 succeeded at 628 (offset 15 lines).
Hunk #2 succeeded at 648 (offset 15 lines).
Hunk #3 succeeded at 702 (offset 15 lines).
Hunk #4 succeeded at 717 (offset 15 lines).
applying patch /nix/store/j9lspxnlbkrcskxpxg7q6nb74wnn6v2b-darwin-plistbuddy-workaround.patch
patching file cmake/builtin-config-ix.cmake
Hunk #1 succeeded at 100 (offset 3 lines).
applying patch /nix/store/jd7mnr62kxgks1rwnrrfg22vwnggkpxf-armv7l.patch
patching file cmake/builtin-config-ix.cmake
Hunk #1 FAILED at 24.
1 out of 1 hunk FAILED -- saving rejects to file cmake/builtin-config-ix.cmake.rej
patching file lib/builtins/CMakeLists.txt
Hunk #1 succeeded at 562 with fuzz 2 (offset 88 lines).
Hunk #2 FAILED at 596.
1 out of 2 hunks FAILED -- saving rejects to file lib/builtins/CMakeLists.txt.rej
error: builder for '/nix/store/lzn83jsmycjbakly6ndfsgqflga1p2g2-compiler-rt-libc-unstable-2022-26-07.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/k6gm4ljvgqiffr90phj7drq5lwlk0zr8-clang-wrapper-unstable-2022-26-07.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-clang-unstable-2022-26-07.drv-3': Directory not empty
error: 1 dependencies of derivation '/nix/store/pwmsh8mljyjzv1ql8zwfpb4qg39lp06w-mesa-22.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21rimxydc53lsfpn7x9pac33cg4rq4hx-opengl-drivers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i8xxc0k75igxwhkbhfzdwfa03bqncnvg-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dxz7pap3w9fblq3hygjd1412dxzr3car-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ywzi0jqcvd4gh1mvrqrhcyj61x9102fb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lja802dl57v324cbp4hsycjajcnla1np-nixos-system-uhyret-23.05pre440928.aa1d74709f5.drv' failed to build
```

I will try playing with it a bit more.
