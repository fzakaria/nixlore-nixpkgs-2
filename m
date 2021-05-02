From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Sun, 02 May 2021 23:18:11 +0000
Message-ID: <121542.r650005828@nixpkgs.nixlore.dev>
In-Reply-To: <121542@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#pullrequestreview-650005828
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nice program, thanks for packaging :sparkles:

the code looks ok to me

when i click the + in the program, it crashes
```
[nix-shell:~/.cache/nixpkgs-review/pr-121542]$ RUST_BACKTRACE=1 authenticator
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: BoolError { message: "Failed to create element from factory name", filename: "/build/authenticator-4.0.3-vendor.tar.gz/gstreamer/src/auto/element_factory.rs", function: "gstreamer::auto::element_factory", line: 195 }', src/widgets/camera.rs:218:60
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: core::result::Result<T,E>::unwrap
   4: authenticator::widgets::camera::Camera::init_pipelines
   5: authenticator::widgets::camera::Camera::do_event
   6: authenticator::widgets::camera::Camera::init_widgets::{{closure}}
   7: glib::main_context_channel::dispatch
   8: g_main_context_dispatch
   9: g_main_context_iterate.constprop.0
  10: g_main_context_iteration
  11: g_application_run
  12: <O as gio::application::ApplicationExtManual>::run
  13: authenticator::application::Application::run
  14: authenticator::main
  15: core::ops::function::FnOnce::call_once
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.


[nix-shell:~/.cache/nixpkgs-review/pr-121542]$ RUST_BACKTRACE=full authenticator
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: BoolError { message: "Failed to create element from factory name", filename: "/build/authenticator-4.0.3-vendor.tar.gz/gstreamer/src/auto/element_factory.rs", function: "gstreamer::auto::element_factory", line: 195 }', src/widgets/camera.rs:218:60
stack backtrace:
   0:     0x5632204ad05c - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hc72b2a79902e20a2
   1:     0x5632204d467f - core::fmt::write::h363ea858f8d20109
   2:     0x5632204acdb6 - std::io::Write::write_fmt::hdcbf0bc3dc301e4b
   3:     0x5632204964a5 - std::panicking::default_hook::{{closure}}::hf776c4b8a29e2c23
   4:     0x563220496073 - std::panicking::default_hook::hd9a17e7e9b9c0d25
   5:     0x563220496ad5 - std::panicking::rust_panic_with_hook::hf65e38fdef13d248
   6:     0x5632204ad877 - std::panicking::begin_panic_handler::{{closure}}::h469be7df0b5aefa3
   7:     0x5632204ad1bc - std::sys_common::backtrace::__rust_end_short_backtrace::hc9b4220705693734
   8:     0x563220496682 - rust_begin_unwind
   9:     0x5632204d4421 - core::panicking::panic_fmt::h0c4f421549c9e9f1
  10:     0x5632204d2573 - core::result::unwrap_failed::h8da17880605929b5
  11:     0x56321f5f06a1 - core::result::Result<T,E>::unwrap::he677132f5bf5744d
  12:     0x56321f400442 - authenticator::widgets::camera::Camera::init_pipelines::hcd572de4f74f9af5
  13:     0x56321f40184f - authenticator::widgets::camera::Camera::do_event::h14839b71801bf405
  14:     0x56321f648877 - authenticator::widgets::camera::Camera::init_widgets::{{closure}}::hbd42baea94386a18
  15:     0x56321f49326a - glib::main_context_channel::dispatch::h2fbbd15ba710d98d
  16:     0x7f3ce395bbcb - g_main_context_dispatch
  17:     0x7f3ce395be78 - g_main_context_iterate.constprop.0
  18:     0x7f3ce395bf2f - g_main_context_iteration
  19:     0x7f3ce3b6dec5 - g_application_run
  20:     0x56321f5d0d62 - <O as gio::application::ApplicationExtManual>::run::h71125d733ac66586
  21:     0x56321f693da7 - authenticator::application::Application::run::haff78cff5a987b9a
  22:     0x56321f68803b - authenticator::main::ha36641ba04d2867f
  23:     0x56321f513dcb - core::ops::function::FnOnce::call_once::h56c6188d345d73a7
  24:     0x56321f40934e - std::sys_common::backtrace::__rust_begin_short_backtrace::h1d156fdbd150dfaf
  25:     0x56321f6c4101 - std::rt::lang_start::{{closure}}::he400c6acffbfe16b
  26:     0x563220496e8a - std::rt::lang_start_internal::h085ffe6d399bf24c
  27:     0x56321f6c40d7 - std::rt::lang_start::h2f6f1575f77c84a4
  28:     0x56321f68815a - main
  29:     0x7f3ce330bded - __libc_start_main
  30:     0x56321f3d6b9a - _start
  31:                0x0 - <unknown>
```
so it seem not usable
