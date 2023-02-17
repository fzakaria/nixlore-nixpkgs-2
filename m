From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `authenticator-4.1.6`: Failed to retrieve template child
Date: Fri, 17 Feb 2023 10:09:09 +0000
Message-ID: <216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216770
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The application fails to start with the following error:
```console
[user@system:~]$ RUST_BACKTRACE=full authenticator
2023-02-17T10:02:24.141351Z  INFO authenticator::application: Authenticator (com.belmoussaoui.Authenticator)
2023-02-17T10:02:24.141373Z  INFO authenticator::application: Version: 4.1.6 ()
2023-02-17T10:02:24.141376Z  INFO authenticator::application: Datadir: /nix/store/dsb3czn6nkzqi3hs2kw38mqnnf87f3h8-authenticator-4.1.6/share/authenticator
2023-02-17T10:02:24.153104Z  INFO authenticator::models::database: Running DB Migrations...
2023-02-17T10:02:24.153269Z  INFO authenticator::models::database: Database pool initialized.
thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/authenticator-4.1.6-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
stack backtrace:
   0:     0x560e5b4ed7a9 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hc3295717f362dffd
   1:     0x560e5b52191e - core::fmt::write::h3fb106f148721ced
   2:     0x560e5b502a35 - std::io::Write::write_fmt::hcd3b3704b0c53d27
   3:     0x560e5b4ed565 - std::sys_common::backtrace::print::hbd6a7285aab48741
   4:     0x560e5b50f9bf - std::panicking::default_hook::{{closure}}::h0f72cdacd638214c
   5:     0x560e5b50f6e5 - std::panicking::default_hook::hac258dc5dca473a9
   6:     0x560e5b50ffdf - std::panicking::rust_panic_with_hook::h2e8c0695c388bdee
   7:     0x560e5b4edad2 - std::panicking::begin_panic_handler::{{closure}}::h192eca38cc2c43d2
   8:     0x560e5b4ed8fc - std::sys_common::backtrace::__rust_end_short_backtrace::ha89f9e1a3bce7ed6
   9:     0x560e5b50fb72 - rust_begin_unwind
  10:     0x560e5abe2e93 - core::panicking::panic_fmt::h35982a44ff3b9a81
  11:     0x560e5ac99d0e - <authenticator::widgets::editable_label::imp::EditableLabel as gtk4::subclass::widget::CompositeTemplate>::check_template_children::h4aa05d6091c498b8
  12:     0x560e5ae3ca82 - glib::subclass::types::instance_init::he931f6105a76f38c
  13:     0x7f6f32fb85e9 - g_type_create_instance
  14:     0x7f6f32f9bed0 - g_object_new_internal
  15:     0x7f6f32f9d5cc - g_object_new_with_properties
  16:     0x7f6f32f9e1d1 - g_object_new
  17:     0x7f6f31f0d7b9 - _gtk_builder_construct
  18:     0x7f6f31f0f335 - builder_construct
  19:     0x7f6f31f11bb2 - end_element
  20:     0x7f6f31f0f4bf - proxy_end_element
  21:     0x7f6f32117538 - _gtk_buildable_parser_replay_precompiled
  22:     0x7f6f31f1256c - _gtk_builder_parser_parse_buffer
  23:     0x7f6f31f0aee9 - gtk_builder_extend_with_template
  24:     0x7f6f320f561f - gtk_widget_init_template
  25:     0x560e5ae3c7cf - glib::subclass::types::instance_init::hbd67002040dca2ac
  26:     0x7f6f32fb85e9 - g_type_create_instance
  27:     0x7f6f32f9bed0 - g_object_new_internal
  28:     0x7f6f32f9d5cc - g_object_new_with_properties
  29:     0x7f6f32f9e1d1 - g_object_new
  30:     0x7f6f31f0d7b9 - _gtk_builder_construct
  31:     0x7f6f31f0f335 - builder_construct
  32:     0x7f6f31f11bb2 - end_element
  33:     0x7f6f31f0f4bf - proxy_end_element
  34:     0x7f6f32117538 - _gtk_buildable_parser_replay_precompiled
  35:     0x7f6f31f1256c - _gtk_builder_parser_parse_buffer
  36:     0x7f6f31f0aee9 - gtk_builder_extend_with_template
  37:     0x7f6f320f561f - gtk_widget_init_template
  38:     0x560e5ae3b84e - glib::subclass::types::instance_init::h740f1cf2717690bc
  39:     0x7f6f32fb85e9 - g_type_create_instance
  40:     0x7f6f32f9bed0 - g_object_new_internal
  41:     0x7f6f32f9d7e0 - g_object_newv
  42:     0x560e5b4cd360 - glib::object::Object::new_internal::h917aa1d7466b47fb
  43:     0x560e5b4cceba - glib::object::Object::with_type::heb34da75e7c0ccdc
  44:     0x560e5ac8841b - glib::object::Object::new::h2e55d339208ef4e8
  45:     0x560e5ad52bbf - authenticator::application::Application::create_window::hdee5d698387c3d4b
  46:     0x560e5ad18797 - <authenticator::application::imp::Application as gio::subclass::application::ApplicationImpl>::activate::h3e0717f8f0b4dacb
  47:     0x560e5ac1866d - gio::subclass::application::application_activate::h9ba6d776ffd21531
  48:     0x7f6f32f96619 - _g_closure_invoke_va
  49:     0x7f6f32fb02b7 - g_signal_emit_valist
  50:     0x7f6f32fb056f - g_signal_emit
  51:     0x7f6f31cffc18 - g_application_real_local_command_line
  52:     0x560e5ac18b2f - gio::subclass::application::application_local_command_line::h2465f4e405e16ac3
  53:     0x7f6f31cffda6 - g_application_run
  54:     0x560e5ad525c8 - authenticator::application::Application::run::h876b5a1eb152951a
  55:     0x560e5ac7cc18 - authenticator::main::h9c53bfc3a595e1a7
  56:     0x560e5adfa9e3 - std::sys_common::backtrace::__rust_begin_short_backtrace::h470d02baa4de8a33
  57:     0x560e5ac9bbb9 - std::rt::lang_start::{{closure}}::ha2d02bbbd648d76c
  58:     0x560e5b501a54 - std::rt::lang_start_internal::hb4f207ee214b8528
  59:     0x560e5ac7df05 - main
  60:     0x7f6f3142924e - __libc_start_call_main
  61:     0x7f6f31429309 - __libc_start_main_alias_1
  62:     0x560e5abe34a5 - _start
  63:                0x0 - <unknown>
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to run the application

### Expected behavior
The application should start and work properly.

### Notify maintainers

@austinbutler

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230215.28319de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216770
