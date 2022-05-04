From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of `rustup` fails in tests: Text file busy
Date: Wed, 04 May 2022 13:43:34 +0000
Message-ID: <142629.c1117331326@nixpkgs.nixlore.dev>
In-Reply-To: <142629@nixpkgs.nixlore.dev>
References: <142629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142629#issuecomment-1117331326
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still happening for me on NixOS 21.11 on Ryzen 5950X + btrfs + regular (not hardened) kernel.

```
test updater_is_deleted_after_running_rustc ... ok
test update_installs_clippy_cargo_and ... ok
test updater_is_deleted_after_running_rustup ... ok
test updater_leaves_itself_for_later_deletion ... ok

failures:

---- as_rustup_setup stdout ----
inprocess: true
status: Some(0)
----- stdout

----- stderr

inprocess: true
status: Some(0)
----- stdout

----- stderr
info: auto-self-update mode set to 'disable'

thread 'as_rustup_setup' panicked at 'Unable to run test command: Os { code: 26, kind: ExecutableFileBusy, message: "Text file busy" }', tests/mock/clitools.rs:685:21
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    as_rustup_setup

test result: FAILED. 44 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 26.55s

error: test failed, to rerun pass '--test cli-self-upd'
```
