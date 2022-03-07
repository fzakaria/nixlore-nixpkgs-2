From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Mon, 07 Mar 2022 23:59:52 +0000
Message-ID: <162984.c1061264288@nixpkgs.nixlore.dev>
In-Reply-To: <162984@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#issuecomment-1061264288
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with `steam-run`, there are probably some runtime libraries missing. Using `strace` it seems that it is trying to load `ligEGL.so` and `libvulkan.1.so`. Reading the documentation on wgpu, it seems that it needs one of the two as backends for rendering. I tried adding `libGL` to `LD_LIBRARY_PATH` but it does not work and gives this error:
```
thread 'main' panicked at 'Error in Surface::configure: invalid surface', /build/lapce-0.0.10-vendor.tar.gz/wgpu/src/backend/direct.rs:214:9
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: wgpu::backend::direct::Context::handle_error_fatal
   3: <wgpu::backend::direct::Context as wgpu::Context>::surface_configure
   4: piet_wgpu::WgpuRenderer::set_size
   5: druid::window::Window<T>::new
   6: druid::win_handler::AppState<T>::build_native_window
   7: lapce_core::app::lanuch
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
However, adding `vulkan-loader` works:
```
LD_LIBRARY_PATH=/nix/store/9a417mnzmkz7nbdq3kqpa5520qlggxga-vulkan-loader-1.2.189.1/lib nix run github:Eliot00/nixpkgs/lapce-init#lapce
```
Adding this:
```nix
  preFixup = ''
    patchelf --add-needed libvulkan.so.1 $out/bin/lapce
  '';
```
Along with `autoPatchelfHook` in `nativeBuildInputs` and `vulkan-loader` in `buildInputs` seems to work. However, it is not ideal and there may be a better approach (possibly fixing it upstream).

Probably they should mention the vulkan / GL dependency upstream or modify their build like suggested here:
https://github.com/gfx-rs/wgpu-rs/issues/332
