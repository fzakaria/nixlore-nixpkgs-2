From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glide: (glide-player) package request: rust gstreamer CLI video player
Date: Tue, 09 May 2023 18:11:01 +0000
Message-ID: <163387.c1540641069@nixpkgs.nixlore.dev>
In-Reply-To: <163387@nixpkgs.nixlore.dev>
References: <163387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163387#issuecomment-1540641069
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, rustPlatform
, fetchFromGitHub
, pkg-config
, wrapGAppsHook
, gst_all_1
}:

rustPlatform.buildRustPackage rec {
  pname = "glide-media-player";
  version = "0.5.11";

  src = fetchFromGitHub {
    owner = "philn";
    repo = "glide";
    rev = version;
    hash = "sha256-B8JfxwMNMPNgfZNWQyRAlwXL+UCCvBsOlUZFiPb+UZo=";
  };

  cargoHash = "sha256-3AEncB1ExenKAlQMmSQ5I3mDQ9EWtlVp6WwuQWH1fZI=";

  nativeBuildInputs = [ pkg-config wrapGAppsHook ];

  buildInputs = [
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-good
  ];
}
```
Stuck here
```
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: BoolError { message: "Failed to get cast value to a different type Unexpected None", filename: "/build/glide-media-player-0.5.11-vendor.tar.gz/glib/src/object.rs", function: "glib::object", line: 2301 }', /build/glide-media-player-0.5.11-vendor.tar.gz/glib/src/object.rs:2307:42
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: <T as glib::object::ObjectExt>::property
   4: <O as gtk::auto::widget::WidgetExt>::connect_configure_event::configure_event_trampoline
   5: _gtk_marshal_BOOLEAN__BOXED
   6: g_closure_invoke
   7: signal_emit_unlocked_R.isra.0
   8: g_signal_emit_valist
   9: g_signal_emit
  10: gtk_widget_event_internal.part.0
  11: gtk_drawing_area_send_configure
  12: gtk_drawing_area_realize
  13: g_closure_invoke
  14: signal_emit_unlocked_R.isra.0
  15: g_signal_emit_valist
  16: g_signal_emit
  17: gtk_widget_realize.localalias
  18: gtk_widget_map
  19: gtk_box_forall
  20: gtk_container_map
  21: g_closure_invoke
  22: signal_emit_unlocked_R.isra.0
  23: g_signal_emit_valist
  24: g_signal_emit
  25: gtk_widget_map
  26: gtk_window_map
  27: g_closure_invoke
  28: signal_emit_unlocked_R.isra.0
  29: g_signal_emit_valist
  30: g_signal_emit
  31: gtk_widget_map
  32: gtk_window_show
  33: g_closure_invoke
  34: signal_emit_unlocked_R.isra.0
  35: g_signal_emit_valist
  36: g_signal_emit
  37: gtk_widget_show
  38: glide::VideoPlayer::start
  39: <O as gio::auto::application::ApplicationExt>::connect_activate::activate_trampoline
  40: g_closure_invoke
  41: signal_emit_unlocked_R.isra.0
  42: g_signal_emit_valist
  43: g_signal_emit
  44: g_application_real_local_command_line
  45: g_application_run
  46: <O as gio::application::ApplicationExtManual>::run_with_args
  47: glide::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
I think maybe updating the registry would help, but I'd better waiting for the next release if possible...
