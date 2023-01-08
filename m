From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pw-viz: 0.1.0 -> 0.2.0
Date: Sun, 08 Jan 2023 17:11:15 +0000
Message-ID: <209590.c1374883488@nixpkgs.nixlore.dev>
In-Reply-To: <209590@nixpkgs.nixlore.dev>
References: <209590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209590#issuecomment-1374883488
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @QuantMint thanks for pointing that out, I don't have a wayland set up to test this on, can you check if it work for you now?
```
RUST_BACKTRACE=full pw-viz
thread 'main' panicked at 'internal error: entered unreachable code', /build/pw-viz-0.2.0-vendor.tar.gz/winit/src/platform_impl/linux/wayland/window/mod.rs:297:77
stack backtrace:
   0:     0x564f54fdd7d6 - <unknown>
   1:     0x564f54dfaccc - <unknown>
   2:     0x564f54ff4ea4 - <unknown>
   3:     0x564f54ffa9f4 - <unknown>
   4:     0x564f54ffb542 - <unknown>
   5:     0x564f54fddbfb - <unknown>
   6:     0x564f54fddb96 - <unknown>
   7:     0x564f54ffaf00 - <unknown>
   8:     0x564f54da65f2 - <unknown>
   9:     0x564f54da665c - <unknown>
  10:     0x564f54e60bf3 - <unknown>
  11:     0x564f5505bd22 - <unknown>
  12:     0x7f93f31f7873 - wl_closure_dispatch
  13:     0x7f93f31f3a56 - dispatch_event.isra.0
  14:     0x7f93f31f540c - wl_display_dispatch_queue_pending
  15:     0x7f93f31f595f - wl_display_roundtrip_queue
  16:     0x564f54e7acbd - <unknown>
  17:     0x564f54e283d2 - <unknown>
  18:     0x564f54e9367e - <unknown>
  19:     0x564f54f7f98f - <unknown>
  20:     0x564f54f63273 - <unknown>
  21:     0x564f54f7b301 - <unknown>
  22:     0x564f54f7e65d - <unknown>
  23:     0x7f93f342924e - __libc_start_call_main
  24:     0x7f93f3429309 - __libc_start_main_alias_1
  25:     0x564f54db8db5 - <unknown>
  26:                0x0 - <unknown>
[wayland-client error] A handler for wl_keyboard panicked.
zsh: IOT instruction (core dumped)  RUST_BACKTRACE=full pw-viz
```
This looks similar to: https://github.com/Smithay/wayland-rs/issues/372
