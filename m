From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Fri, 25 Aug 2023 14:00:23 +0000
Message-ID: <251365.c1693406907@nixpkgs.nixlore.dev>
In-Reply-To: <251365@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#issuecomment-1693406907
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tested multiple binaries without success because I am running X11/i3, so it obviously fails, but binaries do not crash for wrong reasons.
>
> It has an X11 backend — I think you should be able to run cosmic-comp. What errors?
>
> EDIT: alternatively, you can of course try running cosmic-comp in its own VT.

I do not have DRM on my X11 server I believe.
```
2023-08-25T13:53:34.095630Z ERROR smithay::backend::egl::ffi: [EGL] 0x3002 (BAD_ACCESS) eglInitialize: EGL_BAD_ACCESS error: In eglInitialize: EGLDisplay (0x55ba11929660): Backend failed to allocate context

2023-08-25T13:53:34.095657Z  WARN smithay::backend::x11: Failed to init X11 surface via egl, falling back to dri3: Failed to initialize EGL. Err: EGL cannot access a requested resource (for example a context is bound in another thread).
2023-08-25T13:53:34.095686Z ERROR smithay::backend::x11: error=The X server is not capable of direct rendering
2023-08-25T13:53:34.095739Z  WARN cosmic_comp::backend: Initializing X11 Backend failed. err=Could not get DRM node used by X server

Caused by:
    The X server is not capable of direct rendering
2023-08-25T13:53:34.096950Z ERROR panic: thread 'main' panicked at 'Failed to initialize any backend! Wayland status: NoCompositorListening X11 status: LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libXcursor.so.1: cannot open shared object file: No such file or directory); opening library failed (libXcursor.so: cannot open shared object file: No such file or directory)" })': /build/cargo-vendor-dir/winit-0.28.6/src/platform_impl/linux/mod.rs:757
   0: <backtrace::capture::Backtrace as core::default::Default>::default
   1: log_panics::Config::install_panic_hook::{{closure}}
   2: std::panicking::rust_panic_with_hook
   3: std::panicking::begin_panic_handler::{{closure}}
   4: std::sys_common::backtrace::__rust_end_short_backtrace
   5: rust_begin_unwind
   6: core::panicking::panic_fmt
   7: smithay::backend::winit::init
   8: cosmic_comp::backend::winit::init_backend
   9: cosmic_comp::backend::init_backend_auto
  10: cosmic_comp::main
  11: std::sys_common::backtrace::__rust_begin_short_backtrace
  12: main
  13: __libc_start_call_main
  14: __libc_start_main@@GLIBC_2.34
  15: _start
```
