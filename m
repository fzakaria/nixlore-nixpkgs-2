From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `authenticator-4.1.6`: Failed to retrieve template child
Date: Fri, 17 Feb 2023 10:16:58 +0000
Message-ID: <216770.c1434427566@nixpkgs.nixlore.dev>
In-Reply-To: <216770@nixpkgs.nixlore.dev>
References: <216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216770#issuecomment-1434427566
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with [`fractal-next`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/fractal-next/default.nix) (@schuelermine):
```console
[user@system:~]$ RUST_BACKTRACE=full fractal
2023-02-17T10:17:45.527327Z  INFO fractal::application: Fractal (org.gnome.Fractal)
2023-02-17T10:17:45.527349Z  INFO fractal::application: Version: 5-alpha1 ()
2023-02-17T10:17:45.527353Z  INFO fractal::application: Datadir: /nix/store/4rdijckbxvr6hyhp6zshx7jw9iv7wr00-fractal-next-5-alpha1/share/fractal
thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/cargo-deps-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
stack backtrace:
   0:     0x55f1c993d059 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hc3295717f362dffd
   1:     0x55f1c9975b1e - core::fmt::write::h3fb106f148721ced
   2:     0x55f1c9954295 - std::io::Write::write_fmt::hcd3b3704b0c53d27
   3:     0x55f1c993ce15 - std::sys_common::backtrace::print::hbd6a7285aab48741
   4:     0x55f1c9961a3f - std::panicking::default_hook::{{closure}}::h0f72cdacd638214c
   5:     0x55f1c9961765 - std::panicking::default_hook::hac258dc5dca473a9
   6:     0x55f1c996205f - std::panicking::rust_panic_with_hook::h2e8c0695c388bdee
   7:     0x55f1c993d382 - std::panicking::begin_panic_handler::{{closure}}::h192eca38cc2c43d2
   8:     0x55f1c993d1ac - std::sys_common::backtrace::__rust_end_short_backtrace::ha89f9e1a3bce7ed6
   9:     0x55f1c9961bf2 - rust_begin_unwind
  10:     0x55f1c7ff77e3 - core::panicking::panic_fmt::h35982a44ff3b9a81
  11:     0x55f1c8c81f96 - <fractal::account_switcher::imp::AccountSwitcher as gtk4::subclass::widget::CompositeTemplate>::check_template_children::hfc716abb7dfc7040
  12:     0x55f1c8610bce - glib::subclass::types::instance_init::h46fd138c11300acf
  13:     0x7f0ce74b85e9 - g_type_create_instance
  14:     0x7f0ce749bed0 - g_object_new_internal
  15:     0x7f0ce749d94c - g_object_newv
  16:     0x55f1c98aaa30 - glib::object::Object::new_internal::h9cd13160377826ad
  17:     0x55f1c98aa58a - glib::object::Object::with_type::h59051af901d76465
  18:     0x55f1c8780dab - glib::object::Object::new::h3eafa3509236faf5
  19:     0x55f1c8586ff1 - glib::subclass::types::ObjectSubclass::with_class::h59c68fafef356286
  20:     0x55f1c8613a3a - glib::subclass::types::instance_init::h85e6f0df00e0c82e
  21:     0x7f0ce74b85e9 - g_type_create_instance
  22:     0x7f0ce749bed0 - g_object_new_internal
  23:     0x7f0ce749d7e0 - g_object_newv
  24:     0x55f1c98aaa30 - glib::object::Object::new_internal::h9cd13160377826ad
  25:     0x55f1c98aa58a - glib::object::Object::with_type::h59051af901d76465
  26:     0x55f1c877fb5b - glib::object::Object::new::h15c0efbc8b6ce8c9
  27:     0x55f1c8731912 - <fractal::application::imp::Application as gio::subclass::application::ApplicationImpl>::activate::hfe43a48f354649ce
  28:     0x55f1c845346d - gio::subclass::application::application_activate::h815a8296d4e70918
  29:     0x7f0ce7496619 - _g_closure_invoke_va
  30:     0x7f0ce74b02b7 - g_signal_emit_valist
  31:     0x7f0ce74b056f - g_signal_emit
  32:     0x7f0ce75c3c18 - g_application_real_local_command_line
  33:     0x55f1c845392f - gio::subclass::application::application_local_command_line::hd91884bd539946e4
  34:     0x7f0ce75c3da6 - g_application_run
  35:     0x55f1c85ae5ba - fractal::application::Application::run::h96cfc890d7a67cb8
  36:     0x55f1c83359c4 - fractal::main::he887fb63fe4bd163
  37:     0x55f1c852d073 - std::sys_common::backtrace::__rust_begin_short_backtrace::hab837dd598960de1
  38:     0x55f1c8bca959 - std::rt::lang_start::{{closure}}::h6c6b9388595fb70d
  39:     0x55f1c99532a4 - std::rt::lang_start_internal::hb4f207ee214b8528
  40:     0x55f1c83429fc - main
  41:     0x7f0ce642924e - __libc_start_call_main
  42:     0x7f0ce6429309 - __libc_start_main_alias_1
  43:     0x55f1c7ff7e45 - _start
  44:                0x0 - <unknown>
```
