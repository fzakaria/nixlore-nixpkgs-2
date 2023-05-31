From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Wed, 31 May 2023 05:45:28 +0000
Message-ID: <235072.c1569530818@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1569530818
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
Were you able to make it run? It panics when I try to make it run. This is from the `results/` of nixpkgs-review
```
❯ RUST_BACKTRACE=full ./results/onagre/bin/onagre
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at 'Error in Surface::configure: invalid surface', /build/cargo-vendor-dir/wgpu-0.12.0/src/backend/direct.rs:214:9
stack backtrace:
   0:     0x55d3da6e7f7c - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h1792633461806265
   1:     0x55d3da39860e - core::fmt::write::h86858dfe747be413
   2:     0x55d3da6fd434 - std::io::Write::write_fmt::h74e0842d6f1ebf1a
   3:     0x55d3da6e7d4f - std::sys_common::backtrace::print::h18201883e81727b4
   4:     0x55d3da6fd80f - std::panicking::default_hook::{{closure}}::he7684422edfb8e5d
   5:     0x55d3da6fe441 - std::panicking::rust_panic_with_hook::hb89fb9ee5a2c564f
   6:     0x55d3da6e82e4 - std::panicking::begin_panic_handler::{{closure}}::hc641e1ce95f25c1f
   7:     0x55d3da6e8246 - std::sys_common::backtrace::__rust_end_short_backtrace::h6a9bb70d00ab18d8
   8:     0x55d3da6fdce1 - rust_begin_unwind
   9:     0x55d3da18b092 - core::panicking::panic_fmt::h71a20a5609c5aabf
  10:     0x55d3da82b078 - wgpu::backend::direct::Context::handle_error_fatal::h1d5e0ab2329cf8f5
  11:     0x55d3da8be0ac - wgpu::Surface::configure::hccdf67307e806968
  12:     0x55d3da1d1ce1 - iced_winit::application::run_instance::{{closure}}::h1dbedfc52f71b38e
  13:     0x55d3da1e24b2 - iced_winit::application::run::{{closure}}::hd5ae6b33f24f4c64
  14:     0x55d3da278452 - winit::platform_impl::platform::EventLoop<T>::run_return::h3044e6037b301597
  15:     0x55d3da2f012f - onagre::app::run::h0bc5a1f1348a8441
  16:     0x55d3da319a2a - onagre::main::h7b9e2de1c5bfe731
  17:     0x55d3da216863 - std::sys_common::backtrace::__rust_begin_short_backtrace::h6298e3476a961586
  18:     0x55d3da3231c0 - main
  19:     0x7ff763190ace - __libc_start_call_main
  20:     0x7ff763190b89 - __libc_start_main@@GLIBC_2.34
  21:     0x55d3da1cb915 - _start
  22:                0x0 - <unknown>

```
