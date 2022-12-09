From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustdesk doesn't build
Date: Fri, 09 Dec 2022 20:04:43 +0000
Message-ID: <205366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205366
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A rustdesk`

### Build log
```
error: non-binding let on a synchronization lock
   --> libs/hbb_common/src/config.rs:659:13
    |
659 |         let _ = CONFIG.read().unwrap(); // for lock
    |             ^   ^^^^^^^^^^^^^^^^^^^^^^ this binding will immediately drop the value assigned to it
    |             |
    |             this lock is not assigned to a binding and is immediately dropped
    |
    = note: `#[deny(let_underscore_lock)]` on by default
help: consider binding to an unused variable to avoid immediately dropping the value
    |
659 |         let _unused = CONFIG.read().unwrap(); // for lock
    |             ~~~~~~~
help: consider immediately dropping the value
    |
659 |         drop(CONFIG.read().unwrap()); // for lock
    |         ~~~~~                      +

error: non-binding let on a synchronization lock
   --> libs/hbb_common/src/config.rs:670:13
    |
670 |         let _ = CONFIG.read().unwrap(); // for lock
    |             ^   ^^^^^^^^^^^^^^^^^^^^^^ this binding will immediately drop the value assigned to it
    |             |
    |             this lock is not assigned to a binding and is immediately dropped
    |
help: consider binding to an unused variable to avoid immediately dropping the value
    |
670 |         let _unused = CONFIG.read().unwrap(); // for lock
    |             ~~~~~~~
help: consider immediately dropping the value
    |
670 |         drop(CONFIG.read().unwrap()); // for lock
    |         ~~~~~                      +

error: non-binding let on a synchronization lock
   --> libs/hbb_common/src/config.rs:811:13
    |
811 |         let _ = CONFIG.read().unwrap(); // for lock
    |             ^   ^^^^^^^^^^^^^^^^^^^^^^ this binding will immediately drop the value assigned to it
    |             |
    |             this lock is not assigned to a binding and is immediately dropped
    |
help: consider binding to an unused variable to avoid immediately dropping the value
    |
811 |         let _unused = CONFIG.read().unwrap(); // for lock
    |             ~~~~~~~
help: consider immediately dropping the value
    |
811 |         drop(CONFIG.read().unwrap()); // for lock
    |         ~~~~~                      +

error: could not compile `hbb_common` due to 3 previous errors
warning: build failed, waiting for other jobs to finish...
error: could not compile `hbb_common` due to 3 previous errors
error: builder for '/nix/store/4k3cq0i9jj34vn7r6hyjlwka6ys4qpxm-rustdesk-1.1.9.drv' failed with exit code 101;
       last 10 log lines:
       > 811 |         let _unused = CONFIG.read().unwrap(); // for lock
       >     |             ~~~~~~~
       > help: consider immediately dropping the value
       >     |
       > 811 |         drop(CONFIG.read().unwrap()); // for lock
       >     |         ~~~~~                      +
       >
       > error: could not compile `hbb_common` due to 3 previous errors
       > warning: build failed, waiting for other jobs to finish...
       > error: could not compile `hbb_common` due to 3 previous errors
       For full logs, run 'nix log /nix/store/4k3cq0i9jj34vn7r6hyjlwka6ys4qpxm-rustdesk-1.1.9.drv'.
```
### Additional context

### Notify maintainers

@leixb

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 23.05 (Stoat), 23.05.20221205.6e51c97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-21.11pre299825.d8079260a30"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205366
