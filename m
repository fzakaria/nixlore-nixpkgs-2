From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.1.0 -> 5.0.1
Date: Wed, 03 Aug 2022 07:33:45 +0000
Message-ID: <183607.c1203592008@nixpkgs.nixlore.dev>
In-Reply-To: <183607@nixpkgs.nixlore.dev>
References: <183607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183607#issuecomment-1203592008
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just find out that the icon images are loaded incorrectly, such that only cli works.
```txt
RUST_BACKTRACE=1 czkawka_gui
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Error { domain: gdk-pixbuf-error-quark, code: 3, message: "Unrecognized image file format" }', czkawka_gui/src/help_functions.rs:709:67
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: czkawka_gui::help_functions::set_icon_of_button
   4: czkawka_gui::gui_structs::gui_upper_notebook::GuiUpperNotebook::create_from_builder
   5: czkawka_gui::build_ui
   6: <O as gio::auto::application::ApplicationExt>::connect_command_line::command_line_trampoline
   7: _g_cclosure_marshal_INT__OBJECT
   8: g_closure_invoke
   9: signal_emit_unlocked_R
  10: g_signal_emit_valist
  11: g_signal_emit
  12: g_application_call_command_line
  13: g_application_real_local_command_line
  14: g_application_run
  15: <O as gio::application::ApplicationExtManual>::run_with_args
  16: czkawka_gui::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
