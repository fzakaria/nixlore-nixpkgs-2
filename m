From: "PoisonPhang" <PoisonPhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1Password GUI fails to Initialize
Date: Tue, 13 Jun 2023 14:48:13 +0000
Message-ID: <237573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237573
X-GitHub-Login: PoisonPhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

1Password GUI fails to initialize and will not open. Somehow, this works fine on my Thinkpad Carbon X1 Gen 8, but fails on my Desktop.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `_1password-gui` via home-manager following nix-pkgs unstable (see my [nixos-config](https://github.com/PoisonPhang/nixos-config/blob/34f3e9777cbb1820cb53255cac0b242ba58cc8bd/home-modules/packages.nix#L4))
2. Reboot
3. Launch 1Password from `rofi`

### Expected behavior

1Password GUI launches.

### Screenshots
N/A

### Additional context
Log from initial launch:
`~/.config/1Password/logs/1Password_r00001.log`
```
INFO  2023-06-13T08:36:07.483 ThreadId(18) [1P:op-settings/src/store/json_store.rs:113] Settings file "/home/$USER/.config/1Password/settings/settings.json" missing, using defaults.
INFO  2023-06-13T08:36:07.486 ThreadId(18) [client:typescript] Client starting.
INFO  2023-06-13T08:36:07.583 tokio-runtime-worker(ThreadId(3)) [1P:native-messaging/op-native-core-integration/src/lib.rs:281] Starting IPC listener on 1Password-BrowserSupport
INFO  2023-06-13T08:36:07.583 tokio-runtime-worker(ThreadId(3)) [1P:native-messaging/op-native-core-integration/src/lib.rs:293] Active native core integration is awaiting messages
INFO  2023-06-13T08:36:07.584 ThreadId(18) [1P:op-localization/src/lib.rs:241] system locale detected as 'en_US'
INFO  2023-06-13T08:36:07.584 ThreadId(18) [1P:op-localization/src/lib.rs:267] selected translations for EN_US based on detected locale en-US
INFO  2023-06-13T08:36:07.584 ThreadId(18) [status:op-app/src/app.rs:401] App::new(1Password for Linux/80910001 (EN_US), /home/$USER/.config/1Password/1password.sqlite)
INFO  2023-06-13T08:36:07.588 ThreadId(18) [1P:op-db/src/db.rs:120] Starting DB at version: 26
ERROR 2023-06-13T08:36:07.590 ThreadId(18) [1P:op-app/src/app.rs:486] Failed to read password expiry duration setting: Error("EOF while parsing a value", line: 1, column: 0)
ERROR 2023-06-13T08:36:07.595 ThreadId(18) [1P:ssh/op-ssh-config/src/lib.rs:153] Could not open ssh config file in ~/.ssh/config
ERROR 2023-06-13T08:36:07.596 ThreadId(18) [1P:ffi/op-core-node/src/lib.rs:66] Attempted to notify uninitialized App
ERROR 2023-06-13T08:36:07.596 ThreadId(18) [1P:/builds/dev/core/core/ssh/op-ssh-config/src/lib.rs:140] Failed to start ssh config file watcher: Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
ERROR 2023-06-13T08:36:07.615 tokio-runtime-worker(ThreadId(15)) [1P:op-app/src/app/backend.rs:239] AppError at /rustc/a55dd71d5fb0ec5a6a3a9e8c27b2127ba491ce52/library/core/src/convert/mod.rs:550:9
AppExpired(())

Stack backtrace:
   0: tokio::runtime::task::core::CoreStage<T>::poll
   1: tokio::runtime::task::harness::Harness<T,S>::poll
   2: std::thread::local::LocalKey<T>::with
   3: tokio::task::local::LocalSet::tick
   4: tokio::macros::scoped_tls::ScopedKey<T>::set
   5: std::thread::local::LocalKey<T>::with
   6: tokio::park::thread::CachedParkThread::block_on
   7: tokio::runtime::Runtime::block_on
   8: std::sys_common::backtrace::__rust_begin_short_backtrace
   9: core::ops::function::FnOnce::call_once{{vtable.shim}}
  10: <alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once
             at /rustc/a55dd71d5fb0ec5a6a3a9e8c27b2127ba491ce52/library/alloc/src/boxed.rs:1935:9
      <alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once
             at /rustc/a55dd71d5fb0ec5a6a3a9e8c27b2127ba491ce52/library/alloc/src/boxed.rs:1935:9
      std::sys::unix::thread::Thread::new::thread_start
             at /rustc/a55dd71d5fb0ec5a6a3a9e8c27b2127ba491ce52/library/std/src/sys/unix/thread.rs:108:17
  11: start_thread
  12: clone3
```
Response from running `1passwod --toggle`
```console
❯ 1password --toggle 
INFO  2023-06-13T09:44:56.830 ThreadId(18) [1P:op-settings/src/store/json_store.rs:113] Settings file "/home/$USER/.config/1Password/settings/settings.json" missing, using defaults.
INFO  2023-06-13T09:44:56.830 ThreadId(18) [client:typescript] 1Password is already running, closing.
/nix/store/7vpaq17x8i9cfw5zs1nb5padsn6498v1-gvfs-1.50.4/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_static_name
Failed to load module: /nix/store/7vpaq17x8i9cfw5zs1nb5padsn6498v1-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so
```
`~/.config/1Password/logs/1Password_rCURRENT.log`
```
INFO  2023-06-13T08:56:39.441 ThreadId(18) [1P:op-settings/src/store/json_store.rs:113] Settings file "/home/$USER/.config/1Password/settings/settings.json" missing, using defaults.
INFO  2023-06-13T08:56:39.449 ThreadId(18) [client:typescript] 1Password is already running, closing.
```
### Notify maintainers

@pennae @savannidgerinel @midchildan @cole-h

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.11 (Tapir), 23.11.20230611.75a5ebf`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237573
