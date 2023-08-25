From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: espanso crashes on aarch64-darwin
Date: Fri, 25 Aug 2023 22:48:05 +0000
Message-ID: <251468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251468
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building from source works fine, but the `nixpkgs` version crashes with `received unexpected exit code from worker 90, exiting`

### Steps To Reproduce
```console
$ nix shell nixpkgs/master#espanso
$ type -p espanso
/nix/store/87wyz1w2b6fyn3sv886282rwggq5fjym-espanso-2.1.8/bin/espanso
$ rm -r ~/Library/Caches/espanso ~/Library/Application\ Support/espanso
$ mv ~/.config/espanso{,.bak}
$ RUST_BACKTRACE=full espanso launcher
16:46:00 [daemon(63284)] [INFO] reading configs from: "/Users/n8henrie/Library/Application Support/espanso"
16:46:00 [daemon(63284)] [INFO] reading packages from: "/Users/n8henrie/Library/Application Support/espanso/match/packages"
16:46:00 [daemon(63284)] [INFO] using runtime dir: "/Users/n8henrie/Library/Caches/espanso"
16:46:00 [daemon(63284)] [INFO] system info: Darwin v13.4.1 - kernel: 22.5.0
16:46:00 [daemon(63284)] [INFO] watching for changes in path: "/Users/n8henrie/Library/Application Support/espanso"
16:46:00 [daemon(63284)] [INFO] espanso version: 2.1.8
16:46:00 [daemon(63284)] [INFO] spawning the worker process...
16:46:00 [daemon(63284)] [INFO] binded to IPC unix socket: /Users/n8henrie/Library/Caches/espanso/espansodaemonv2.sock
16:46:00 [worker(63285)] [INFO] reading configs from: "/Users/n8henrie/Library/Application Support/espanso"
16:46:00 [worker(63285)] [INFO] reading packages from: "/Users/n8henrie/Library/Application Support/espanso/match/packages"
16:46:00 [worker(63285)] [INFO] using runtime dir: "/Users/n8henrie/Library/Caches/espanso"
16:46:01 [worker(63285)] [INFO] system info: Darwin v13.4.1 - kernel: 22.5.0
16:46:01 [worker(63285)] [INFO] binded to IPC unix socket: /Users/n8henrie/Library/Caches/espanso/espansoworkerv2.sock
16:46:01 [worker(63285)] [INFO] using CocoaAppInfoProvider
16:46:01 [worker(63285)] [INFO] monitoring the status of the daemon process
16:46:01 [worker(63285)] [INFO] monitoring the status of secure input
16:46:01 [worker(63285)] [INFO] using CocoaSource
16:46:01 [daemon(63284)] [ERROR] received unexpected exit code from worker 90, exiting
thread 'main' panicked at 'failed to launch daemon: unexpected error, 'espanso daemon' returned a non-zero exit code.', espanso/src/cli/launcher/mod.rs:213:45
stack backtrace:
   0:        0x1013d6514 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hf8c7ad6b2af08c5b
   1:        0x10140183c - core::fmt::write::h7b7a172eeeb31242
   2:        0x1013e3a20 - std::io::Write::write_fmt::hf40c987f4deeb2be
   3:        0x1013d6364 - std::sys_common::backtrace::print::h68718273d2556572
   4:        0x1013e4728 - std::panicking::default_hook::{{closure}}::hf0ac6dbc01441ed7
   5:        0x1013e4514 - std::panicking::default_hook::h9936ccffc16fcf75
   6:        0x1013e4c64 - std::panicking::rust_panic_with_hook::h71e1e381367a0f55
   7:        0x1013d67cc - std::panicking::begin_panic_handler::{{closure}}::h32fcea1d6dd80c06
   8:        0x1013d65e4 - std::sys_common::backtrace::__rust_end_short_backtrace::hee57bfd2e74caaef
   9:        0x1013e48c4 - _rust_begin_unwind
  10:        0x10143286c - core::panicking::panic_fmt::hbf9dcbc7ba02a1e6
  11:        0x101432b9c - core::result::unwrap_failed::h48233fbc28ab8a4a
  12:        0x100f46b30 - espanso::cli::launcher::launcher_main::h53b06de25842fcd0
  13:        0x100fa95ac - espanso::main::hd2231a537a20a0c7
  14:        0x100f8900c - std::sys_common::backtrace::__rust_begin_short_backtrace::h85e492b19568dddf
  15:        0x100f72c98 - std::rt::lang_start::{{closure}}::h614aee358f25f6d6
  16:        0x1013e47b4 - std::panicking::try::h116fa904f88f5f62
  17:        0x1013c9a40 - std::rt::lang_start_internal::h55a20c5f987d7d01
  18:        0x100faa9e0 - _main
```
### Expected behavior

Should run without crashing

### Notify maintainers

@kimat @thehedgeh0g

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251468
