From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 2.0.2 -> 2.1, mark as broken
Date: Sun, 05 Mar 2023 12:40:11 +0000
Message-ID: <218310.c1455080588@nixpkgs.nixlore.dev>
In-Reply-To: <218310@nixpkgs.nixlore.dev>
References: <218310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218310#issuecomment-1455080588
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not notice anything suspicious in the [code](https://gitlab.gnome.org/World/Fragments/-/blob/a76f4d197d08181e86b099e4faaaef10b9b0b343/src/ui/torrent_page.rs#L48). Here is the full backtrace with debug mode:
```
thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/fragments-2.1-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
stack backtrace:
   0:     0x555b341a3e49 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::haaf5fb1112692432
   1:     0x555b341ddbfe - core::fmt::write::hc9810906af1f037c
   2:     0x555b341b9815 - std::io::Write::write_fmt::h42570a50d1c05a1d
   3:     0x555b341a3c05 - std::sys_common::backtrace::print::hdb4dd2f5727cb1da
   4:     0x555b341c772f - std::panicking::default_hook::{{closure}}::hbf6435d4555f4c42
   5:     0x555b341c7455 - std::panicking::default_hook::hb6b577f7a430b818
   6:     0x555b341c7d4f - std::panicking::rust_panic_with_hook::h2dbb792ca6451cd5
   7:     0x555b341a4172 - std::panicking::begin_panic_handler::{{closure}}::h78627a3718fcdf2c
   8:     0x555b341a3f9c - std::sys_common::backtrace::__rust_end_short_backtrace::h79f584276ca2060b
   9:     0x555b341c78e2 - rust_begin_unwind
  10:     0x555b334b2d73 - core::panicking::panic_fmt::ha005c52a737c94d3
  11:     0x555b335bc51d - <gtk4::subclass::widget::TemplateChild<T> as core::ops::deref::Deref>::deref::h55c7bc6ed952759e
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
  12:     0x555b3356a61a - <fragments::ui::torrent_group::imp::FrgTorrentGroup as gtk4::subclass::widget::CompositeTemplate>::check_template_children::h5742f940182ea5fe
                               at /build/source/src/ui/torrent_group.rs:30:30
  13:     0x555b335f1aa0 - <glib::subclass::types::InitializingObject<T> as gtk4::widget::InitializingWidgetExt>::init_template::hd69b5578d72f41b1
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/widget.rs:108:9
  14:     0x555b3356a70a - <fragments::ui::torrent_group::imp::FrgTorrentGroup as glib::subclass::types::ObjectSubclass>::instance_init::h86bf6f8d5f958840
                               at /build/source/src/ui/torrent_group.rs:49:13
  15:     0x555b335f45d9 - glib::subclass::types::instance_init::hbc784d58edce4c3d
                               at /build/fragments-2.1-vendor.tar.gz/glib/src/subclass/types.rs:857:5
  16:     0x7f096bab75e9 - g_type_create_instance
  17:     0x7f096ba9aed0 - g_object_new_internal
  18:     0x7f096ba9c5cc - g_object_new_with_properties
  19:     0x7f096ba9d1d1 - g_object_new
  20:     0x7f096bf0d7b9 - _gtk_builder_construct
  21:     0x7f096bf0f335 - builder_construct
  22:     0x7f096bf11bb2 - end_element
  23:     0x7f096bf0f4bf - proxy_end_element
  24:     0x7f096c117538 - _gtk_buildable_parser_replay_precompiled
  25:     0x7f096bf1256c - _gtk_builder_parser_parse_buffer
  26:     0x7f096bf0aee9 - gtk_builder_extend_with_template
  27:     0x7f096c0f561f - gtk_widget_init_template
  28:     0x555b335a797b - <O as gtk4::auto::widget::WidgetExt>::init_template::hcb55f5c623992efb
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/auto/widget.rs:1440:13
  29:     0x555b335f1997 - <glib::subclass::types::InitializingObject<T> as gtk4::widget::InitializingWidgetExt>::init_template::h77c3ba378c60b7be
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/widget.rs:107:9
  30:     0x555b335e164a - <fragments::ui::torrent_page::imp::FrgTorrentPage as glib::subclass::types::ObjectSubclass>::instance_init::h60e8e37d4e29c3bc
                               at /build/source/src/ui/torrent_page.rs:52:13
  31:     0x555b335f3071 - glib::subclass::types::instance_init::h1f7bf289f87cc9de
                               at /build/fragments-2.1-vendor.tar.gz/glib/src/subclass/types.rs:857:5
  32:     0x7f096bab75e9 - g_type_create_instance
  33:     0x7f096ba9aed0 - g_object_new_internal
  34:     0x7f096ba9c5cc - g_object_new_with_properties
  35:     0x7f096ba9d1d1 - g_object_new
  36:     0x7f096bf0d7b9 - _gtk_builder_construct
  37:     0x7f096bf0f335 - builder_construct
  38:     0x7f096bf11bb2 - end_element
  39:     0x7f096bf0f4bf - proxy_end_element
  40:     0x7f096c117538 - _gtk_buildable_parser_replay_precompiled
  41:     0x7f096bf1256c - _gtk_builder_parser_parse_buffer
  42:     0x7f096bf0aee9 - gtk_builder_extend_with_template
  43:     0x7f096c0f561f - gtk_widget_init_template
  44:     0x555b3358914b - <O as gtk4::auto::widget::WidgetExt>::init_template::hd609ae5cbc1b9dea
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/auto/widget.rs:1440:13
  45:     0x555b335f1817 - <glib::subclass::types::InitializingObject<T> as gtk4::widget::InitializingWidgetExt>::init_template::h21e29f690f4fa16a
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/widget.rs:107:9
  46:     0x555b335c4fca - <fragments::ui::connection_box::imp::FrgConnectionBox as glib::subclass::types::ObjectSubclass>::instance_init::he9cb527cc86cf3f0
                               at /build/source/src/ui/connection_box.rs:79:13
  47:     0x555b335f3889 - glib::subclass::types::instance_init::h592a99a4dc08f717
                               at /build/fragments-2.1-vendor.tar.gz/glib/src/subclass/types.rs:857:5
  48:     0x7f096bab75e9 - g_type_create_instance
  49:     0x7f096ba9aed0 - g_object_new_internal
  50:     0x7f096ba9c5cc - g_object_new_with_properties
  51:     0x7f096ba9d1d1 - g_object_new
  52:     0x7f096bf0d7b9 - _gtk_builder_construct
  53:     0x7f096bf0f335 - builder_construct
  54:     0x7f096bf11bb2 - end_element
  55:     0x7f096bf0f4bf - proxy_end_element
  56:     0x7f096c117538 - _gtk_buildable_parser_replay_precompiled
  57:     0x7f096bf1256c - _gtk_builder_parser_parse_buffer
  58:     0x7f096bf0aee9 - gtk_builder_extend_with_template
  59:     0x7f096c0f561f - gtk_widget_init_template
  60:     0x555b33512f0b - <O as gtk4::auto::widget::WidgetExt>::init_template::h9726b1ea2d091583
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/auto/widget.rs:1440:13
  61:     0x555b335f19d7 - <glib::subclass::types::InitializingObject<T> as gtk4::widget::InitializingWidgetExt>::init_template::h90dfcbff0fbae71a
                               at /build/fragments-2.1-vendor.tar.gz/gtk4/src/widget.rs:107:9
  62:     0x555b334b838a - <fragments::ui::window::imp::FrgApplicationWindow as glib::subclass::types::ObjectSubclass>::instance_init::h18adc074a75fbd32
                               at /build/source/src/ui/window.rs:69:13
  63:     0x555b335f4329 - glib::subclass::types::instance_init::hb5140755cf9b0704
                               at /build/fragments-2.1-vendor.tar.gz/glib/src/subclass/types.rs:857:5
  64:     0x7f096bab75e9 - g_type_create_instance
  65:     0x7f096ba9aed0 - g_object_new_internal
  66:     0x7f096ba9c7e0 - g_object_newv
  67:     0x555b33fd815a - glib::object::Object::new_internal::hcb44d3dee2e80269
                               at /build/fragments-2.1-vendor.tar.gz/glib/src/object.rs:1312:19
  68:     0x555b33fd76da - glib::object::Object::with_type::hb47fe2883f6b47d3
                               at /build/fragments-2.1-vendor.tar.gz/glib/src/object.rs:1246:18
  69:     0x555b336760d7 - glib::object::Object::new::hd1048d2918aa894c
                               at /build/fragments-2.1-vendor.tar.gz/glib/src/object.rs:1211:12
  70:     0x555b33577c7d - fragments::ui::window::FrgApplicationWindow::new::h9ba05574ce65499c
                               at /build/source/src/ui/window.rs:122:9
  71:     0x555b3350cd0e - fragments::app::FrgApplication::create_window::h8c82290e99d0110f
                               at /build/source/src/app.rs:183:22
  72:     0x555b335c63bd - <fragments::app::imp::FrgApplication as gio::subclass::application::ApplicationImpl>::activate::h793ea2b416534de4
                               at /build/source/src/app.rs:106:26
  73:     0x555b335bd861 - gio::subclass::application::application_activate::h3625b41a0174b088
                               at /build/fragments-2.1-vendor.tar.gz/gio/src/subclass/application.rs:368:5
  74:     0x7f096ba95619 - _g_closure_invoke_va
  75:     0x7f096baaf2b7 - g_signal_emit_valist
  76:     0x7f096baaf56f - g_signal_emit
  77:     0x7f096bbc2d38 - g_application_real_local_command_line
  78:     0x555b3358633e - <T as gio::subclass::application::ApplicationImplExt>::parent_local_command_line::h1e11c1fa4948617c
                               at /build/fragments-2.1-vendor.tar.gz/gio/src/subclass/application.rs:232:23
  79:     0x555b33585c07 - gio::subclass::application::ApplicationImpl::local_command_line::hec018081a65a8b19
                               at /build/fragments-2.1-vendor.tar.gz/gio/src/subclass/application.rs:99:9
  80:     0x555b335bdc09 - gio::subclass::application::application_local_command_line::hab8463f2bf149f9b
                               at /build/fragments-2.1-vendor.tar.gz/gio/src/subclass/application.rs:411:15
  81:     0x7f096bbc2ec6 - g_application_run
  82:     0x555b3359d39f - <O as gio::application::ApplicationExtManual>::run_with_args::h3026a276329797d3
                               at /build/fragments-2.1-vendor.tar.gz/gio/src/application.rs:30:13
  83:     0x555b3359d4c9 - <O as gio::application::ApplicationExtManual>::run::hf679a3b834b8e672
                               at /build/fragments-2.1-vendor.tar.gz/gio/src/application.rs:23:9
  84:     0x555b3350ccc2 - fragments::app::FrgApplication::run::h2c855073cd1a9f91
                               at /build/source/src/app.rs:179:9
  85:     0x555b334b42b9 - fragments::main::h23e3b0a0d458ae56
                               at /build/source/src/main.rs:72:5
  86:     0x555b336419bb - core::ops::function::FnOnce::call_once::hdbb7797902e67526
                               at /build/rustc-1.67.1-src/library/core/src/ops/function.rs:507:5
  87:     0x555b335c587e - std::sys_common::backtrace::__rust_begin_short_backtrace::h04464001bc4365e4
                               at /build/rustc-1.67.1-src/library/std/src/sys_common/backtrace.rs:121:18
  88:     0x555b335dcf11 - std::rt::lang_start::{{closure}}::hef369e3dbca42c38
                               at /build/rustc-1.67.1-src/library/std/src/rt.rs:166:18
  89:     0x555b341b89b4 - std::rt::lang_start_internal::h62a41a9744fc6640
  90:     0x555b335dceea - std::rt::lang_start::hcbca67d374f48e80
                               at /build/rustc-1.67.1-src/library/std/src/rt.rs:165:17
  91:     0x555b334b431e - main
  92:     0x7f096b02924e - __libc_start_call_main
  93:     0x7f096b029309 - __libc_start_main_alias_1
  94:     0x555b334b3ca5 - _start
  95:                0x0 - <unknown>

```
Patch I used
```patch
--- a/pkgs/applications/networking/p2p/fragments/default.nix
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -41,9 +41,6 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-/KtUcj41s9WeHzIgGWhYQv6oD/Df7WOnJAPuS6yGLHk=";
   };
 
-  postPatch = ''
-    patchShebangs build-aux/meson/postinstall.py
-  '';
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
@@ -80,6 +77,15 @@ in stdenv.mkDerivation rec {
       --prefix PATH : "${lib.makeBinPath [ patchedTransmission ]}"
     )
   '';
+  mesonFlags = [
+    "-Dprofile=development"
+  ];
+
+  postPatch = ''
+    substituteInPlace $(grep -lrF 'Self::bind_template(klass);') --replace "Self::bind_template(klass);" "klass.bind_template();"
+  '';
+
+  dontStrip = true;
 
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/World/Fragments";
@@ -87,6 +93,5 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ emilytrau ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    broken = true;
   };
 }
```
