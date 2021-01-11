From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Mon, 11 Jan 2021 12:05:09 +0000
Message-ID: <108738.c757909372@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#issuecomment-757909372
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark Thanks. That explains why the strace command showed the application writing to FD 3 instead of 2 … yeah, there's definitely something of interest in there:

```
02:38:15.342 [ajour][INFO] Ajour 0.6.1 has started.
02:38:15.342 [ajour::gui][DEBUG] config loaded:
Config {
    wow: Wow {
        directory: None,
        flavor: Retail,
    },
    addons: Addons {
        global_release_channel: Stable,
        ignored: {},
        release_channels: {},
        delete_saved_variables: false,
    },
    theme: None,
    column_config: V1 {
        local_version_width: 150,
        remote_version_width: 150,
        status_width: 85,
    },
    window_size: None,
    scale: None,
    backup_directory: None,
    backup_addons: false,
    backup_wtf: false,
    hide_ignored_addons: false,
    self_update_channel: Stable,
    weak_auras_account: {},
    alternating_row_colors: false,
}
02:38:15.342 [ajour::gui][DEBUG] antialiasing: true
02:38:15.358 [panic][ERROR] thread 'main' panicked at 'running Ajour gui: GraphicsAdapterNotFound': src/gui/mod.rs:1053
   0: log_panics::init::{{closure}}
   1: std::panicking::rust_panic_with_hook
   2: rust_begin_unwind
   3: core::panicking::panic_fmt
   4: core::result::unwrap_failed
   5: ajour::gui::run
   6: ajour::main
   7: std::rt::lang_start::{{closure}}
   8: std::rt::lang_start_internal
   9: main
  10: __libc_start_main
  11: _start
```
