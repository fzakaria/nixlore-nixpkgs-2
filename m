From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencv4 tests and blas provider
Date: Wed, 04 Jan 2023 09:42:54 +0000
Message-ID: <208351.c1370697135@nixpkgs.nixlore.dev>
In-Reply-To: <208351@nixpkgs.nixlore.dev>
References: <208351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208351#issuecomment-1370697135
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux failed because of cargo:
```
error: builder for '/nix/store/ap2shazwiv9lzc6vfk5shbwiqpkab7cp-rustc-1.66.0.drv' failed with exit code 2;
       last 10 log lines:
       >           /nix/store/4xvwn9mz1zkw07nngc7bjzxxb22z5f3i-binutils-2.39/bin/ld: /build/rustc-1.66.0-src/build/aarch64-unknown-linux-gnu/stage0-rustc/aarch64-unknown-linux-gnu/release/deps/librustc_driver-2b892224648aedac.so: undefined reference to `__aarch64_cas1_acq'
       >           collect2: error: ld returned 1 exit status
       >           
       >   = help: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
       >   = note: use the `-l` flag to specify native libraries to link
       >   = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#cargorustc-link-libkindname)
       >
       > error: could not compile `rustc-main` due to previous error
       > Build completed unsuccessfully in 0:04:25
       > make: *** [Makefile:12: all] Error 1
       For full logs, run 'nix log /nix/store/ap2shazwiv9lzc6vfk5shbwiqpkab7cp-rustc-1.66.0.drv'.
....
error: 1 dependencies of derivation '/nix/store/wfdcmgcl1x7cs3fhb0zb82kpzsk1i9pi-cargo-1.66.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6h1nmygpy7y53rdpvsjz26snksnm2p30-cargo-build-hook.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0kn3lh8yf25iqykzfx1sh0x7wjiqrh9y-cargo-check-hook.sh.drv' failed to build
error: 3 dependencies of derivation '/nix/store/w52b5361mkq4hbm1vs8qk0gmkb22ra0y-cargo-auditable-0.6.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/9yy1prql699nha4f3wlibnnjxf0vz52p-cargo.drv' failed to build
error: 4 dependencies of derivation '/nix/store/q3gmw7p57biyjwj6hz8p1igxv47g6hnl-cargo-auditable-0.6.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/jjfinj7y42imbsh4axn0d4d4dw7g8gm9-cargo.drv' failed to build
error: 2 dependencies of derivation '/nix/store/b5xhrawxawqaa27bw1cilv7sncbf6hfy-librsvg-2.55.1.drv' failed to build
```

Not sure what happened with darwin builds, they displayed as queued and no direct link to logs present. But I've found this log link https://logs.nix.ci/?attempt_id=f8174375-f5f7-4aee-be64-1ea47874c035&key=nixos%2Fnixpkgs.208351 which probably is the last commits build, and it failed because of qimgv-1.0.3-alpha not supported on darwin and also because because of llvm build timeout. The same problem with qimv is also present for aarch64-darwin - https://logs.nix.ci/?attempt_id=a5ce9a8a-281c-4a10-a47e-6c7754ee5c51&key=nixos%2Fnixpkgs.208351 .  So, looks like that qimv should not be included in darwin builds. But I don't understand how PR with opencv 4.7 and qimv got merged in the first place, it should've failed  CI for the same reason ?
