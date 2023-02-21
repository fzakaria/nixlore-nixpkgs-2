From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Celeste
Date: Tue, 21 Feb 2023 12:10:47 +0000
Message-ID: <215322.c1438373998@nixpkgs.nixlore.dev>
In-Reply-To: <215322@nixpkgs.nixlore.dev>
References: <215322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215322#issuecomment-1438373998
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the applications compiles and runs, however:
```
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', celeste/src/login/gdrive.rs:46:18
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: <O as gtk4::auto::button::ButtonExt>::connect_clicked::clicked_trampoline
   4: _g_closure_invoke_va
   5: g_signal_emit_valist
   6: g_signal_emit
   7: _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv
   8: _g_closure_invoke_va
   9: g_signal_emit_valist
  10: g_signal_emit
  11: gtk_gesture_click_end
  12: g_cclosure_marshal_VOID__BOXEDv
  13: _g_closure_invoke_va
  14: g_signal_emit_valist
  15: g_signal_emit
  16: _gtk_gesture_check_recognized
  17: gtk_gesture_handle_event
  18: gtk_gesture_single_handle_event
  19: gtk_event_controller_handle_event
  20: gtk_widget_run_controllers
  21: _gtk_widget_captured_event
  22: gtk_propagate_event_internal
  23: gtk_main_do_event
  24: surface_event
  25: _gdk_marshal_BOOLEAN__POINTERv
  26: gdk_surface_event_marshallerv
  27: _g_closure_invoke_va
  28: g_signal_emit_valist
  29: g_signal_emit
  30: gdk_surface_handle_event
  31: gdk_event_source_dispatch
  32: g_main_context_dispatch
  33: g_main_context_iterate.constprop.0
  34: g_main_loop_run
  35: glib::main_context_futures::<impl glib::auto::main_context::MainContext>::block_on
  36: celeste::mpsc::Receiver<T>::recv
  37: celeste::login::login
  38: celeste::launch::launch
  39: <O as gio::auto::application::ApplicationExt>::connect_activate::activate_trampoline
  40: g_closure_invoke
  41: signal_emit_unlocked_R.isra.0
  42: g_signal_emit_valist
  43: g_signal_emit
  44: g_application_real_local_command_line
  45: g_application_run
  46: <O as gio::application::ApplicationExtManual>::run_with_args
  47: celeste::main
  ```
  Is what I get whenever I try to connect to any service.
