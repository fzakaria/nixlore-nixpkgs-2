From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Wed, 26 May 2021 12:27:47 +0000
Message-ID: <122998.c848727027@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-848727027
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, just wanted to note that building this on nixos-unstable (https://github.com/NixOS/nixpkgs/commit/ea7d4aa9b8225abd6147339f0d56675d6f1f0fd1) failed for me with the following error while building skia-bindings. Wondered if anyone else has encountered this, or should I open a separate issue for this?

```
error: failed to run custom build command for `skia-bindings v0.35.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/skia-bindings-9f2d67ad80a2db44/build-script-build` (exit code: 101)
  --- stdout
  cargo:rerun-if-env-changed=SKIA_DEBUG
  HOST: x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=SKIA_OFFLINE_SOURCE_DIR
  STARTING OFFLINE BUILD
  cargo:rerun-if-env-changed=SKIA_OFFLINE_NINJA_COMMAND
  cargo:rerun-if-env-changed=SKIA_OFFLINE_GN_COMMAND
  Probing 'python'
  Skia args: is_official_build=true is_debug=false skia_enable_gpu=true skia_use_gl=false skia_use_system_libjpeg_turbo=false skia_use_system_libpng=false skia_use_libwebp_encode=false skia_use_libwebp_decode=false skia_use_system_zlib=false skia_use_xps=false skia_use_dng_sdk=false cc="clang" cxx="clang++" skia_use_vulkan=true skia_enable_spirv_validation=false skia_enable_skshaper=true skia_use_icu=true skia_use_system_icu=false skia_use_harfbuzz=true skia_pdf_subset_harfbuzz=true skia_use_system_harfbuzz=false skia_use_sfntly=false skia_enable_skparagraph=true skia_use_expat=true skia_use_system_expat=false
  Done. Made 76 targets from 36 files in 2261ms
  ninja: Entering directory `/build/source/target/x86_64-unknown-linux-gnu/release/build/skia-bindings-c6613dc34168c33d/out/skia'

  --- stderr
  ninja: fatal: posix_spawn: No such file or directory
  thread 'main' panicked at '`ninja` returned an error, please check the output for details.', /build/neovide-20210515-vendor.tar.gz/skia-bindings/build_support/skia.rs:603:5
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: builder for '/nix/store/2pf74df0x5z47gd1497xgl3j1krl8wv9-neovide-20210515.drv' failed with exit code 101;
```
