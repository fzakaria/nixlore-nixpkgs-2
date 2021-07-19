From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Mon, 19 Jul 2021 18:38:45 +0000
Message-ID: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Getting 1password-gui working with browser-helper (unlocks browser-integration if GUI is unlocked and browser was closed) and system-authentication e.g. fingerprint (which is already working for sudo/i3lock-color via pam)

###### Things done
Translate install-scripts from release-tar (for debian) to nixos-module, tried to make Helper working with secruity-wrapper but still failing with:

Running build-output (1Password-KeyringHelper through wrapper as sudo):
> INFO  2021-07-19T20:36:34.911 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:144] initalizing keyring helper
WARN  2021-07-19T20:36:35.180 main(ThreadId(1)) [1P:foundation/op-sys-info/src/process_verification.rs:124] binary permission verification failed for /nix/store/6krkl5ka31qd8ll1801w5z32cbm6k838-1password-8.1.2-10.BETA/share/1password/1Password-KeyringHelper2
ERROR 2021-07-19T20:36:35.182 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:174] failed to verify keyring helper process permissions, aborting: BinaryPermissions

Running 1password which would start helper & browser-support:
> INFO  2021-07-19T20:36:34.911 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:144] initalizing keyring helper
WARN  2021-07-19T20:36:35.180 main(ThreadId(1)) [1P:foundation/op-sys-info/src/process_verification.rs:124] binary permission verification failed for /nix/store/6krkl5ka31qd8ll1801w5z32cbm6k838-1password-8.1.2-10.BETA/share/1password/1Password-KeyringHelper2
ERROR 2021-07-19T20:36:35.182 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:174] failed to verify keyring helper process permissions, aborting: BinaryPermissions
❯ 1password
INFO  2021-07-19T20:39:11.057 ThreadId(1) [client:typescript] Client starting.
INFO  2021-07-19T20:39:11.106 ThreadId(1) [1P:op-localization/src/lib.rs:155] system locale detected as 'en_US'
INFO  2021-07-19T20:39:11.106 tokio-runtime-worker(ThreadId(3)) [1P:native-messaging/op-native-core-integration/src/lib.rs:201] Starting IPC listener on 1Password-BrowserSupport
INFO  2021-07-19T20:39:11.106 ThreadId(1) [1P:op-localization/src/lib.rs:181] selected translations for EN_US based on detected locale en-US
INFO  2021-07-19T20:39:11.106 ThreadId(1) [status:op-app/src/app.rs:201] App::new(1Password for Linux/80102010 (EN_US), /home/sebtm/.config/1Password/1password.sqlite)
INFO  2021-07-19T20:39:11.106 tokio-runtime-worker(ThreadId(15)) [1P:native-messaging/op-native-core-integration/src/lib.rs:218] Active native core integration is awaiting messages
INFO  2021-07-19T20:39:11.106 ThreadId(1) [1P:op-db/src/db.rs:94] Starting DB at version: 20
INFO  2021-07-19T20:39:11.107 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/google-chrome/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.107 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/google-chrome-beta/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.107 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/google-chrome-unstable/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.107 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/chromium/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.108 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/microsoft-edge-dev/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.108 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/BraveSoftware/Brave-Browser/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.108 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/vivaldi/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.108 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.config/vivaldi-snapshot/NativeMessagingHosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.108 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:70] Created NMH manifest at /home/sebtm/.mozilla/native-messaging-hosts/com.1password.1password.json
INFO  2021-07-19T20:39:11.108 op_executor:invocation_loop(ThreadId(20)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:85] Successfully installed all native messaging manifests.
INFO  2021-07-19T20:39:11.283 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:144] initalizing keyring helper
WARN  2021-07-19T20:39:11.503 main(ThreadId(1)) [1P:foundation/op-sys-info/src/process_verification.rs:124] binary permission verification failed for /nix/store/6krkl5ka31qd8ll1801w5z32cbm6k838-1password-8.1.2-10.BETA/share/1password/1Password-KeyringHelper2
ERROR 2021-07-19T20:39:11.506 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:174] failed to verify keyring helper process permissions, aborting: BinaryPermissions
WARN  2021-07-19T20:39:11.506 op_executor:invocation_loop(ThreadId(20)) [1P:foundation/op-linux/src/kernel_keyring.rs:824] failed to initialize keyring helper, its functionality will be unavailable: Io(Error { kind: UnexpectedEof, message: "failed to fill whole buffer" })
WARN  2021-07-19T20:39:11.506 op_executor:invocation_loop(ThreadId(20)) [1P:op-app/src/app/backend.rs:175] operation blocking event loop invoke Invocation(External(LockScreen(<LockScreenRequest>))) took more than 50 ms (226 ms)
INFO  2021-07-19T20:39:20.653 tokio-runtime-worker(ThreadId(15)) [1P:op-data-layer/src/load.rs:145] loaded 489 items in 8 vaults for account: <secret>
INFO  2021-07-19T20:39:20.658 op_executor:invocation_loop(ThreadId(20)) [1P:op-app/src/app/backend/unlock.rs:81] Lock state changed: Unlocked
INFO  2021-07-19T20:39:22.203 tokio-runtime-worker(ThreadId(14)) [1P:op-syncer/src/sync_job.rs:269] synced account <secret?> (0.135227973s)
INFO  2021-07-19T20:39:22.203 tokio-runtime-worker(ThreadId(14)) [1P:op-data-layer/src/file.rs:501] find_and_complete_pending_uploads: '<secret>'
INFO  2021-07-19T20:39:22.467 tokio-runtime-worker(ThreadId(14)) [1P:op-data-layer/src/sync.rs:475] The B5 Notifier for (<secret>) has connected, now monitoring for events.

So I will try to contact 1Password through their forum :)

-----

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130652
base-commit: 2edf68513fcc329d391a6268cebc77043c9f341c
