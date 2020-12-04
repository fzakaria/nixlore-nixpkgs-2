From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 17:56:33 +0000
Message-ID: <95226.c738928252@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738928252
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The server does not run, however:
>
> ```
> $ RUST_BACKTRACE=1 ./result/bin/veloren-server-cli                                                                                                                                      home  ✭ ✈ ✱
> thread 'main' panicked at 'failed to retrieve git_datetime!', src/util/mod.rs:13:75
> stack backtrace:
> 0: rust_begin_unwind
> 1: core::panicking::panic_fmt
> 2: core::option::expect_failed
> 3: std::sync::once::Once::call_once::{{closure}}
> 4: std::sync::once::Once::call_inner
> 5: std::sync::once::Once::call_once::{{closure}}
> 6: std::sync::once::Once::call_inner
> 7: std::sync::once::Once::call_once::{{closure}}
> 8: std::sync::once::Once::call_inner
> 9: std::sync::once::Once::call_once::{{closure}}
> 10: std::sync::once::Once::call_inner
> 11: <veloren_common::util::DISPLAY_VERSION_LONG as core::ops::deref::Deref>::deref
> 12: veloren_server_cli::main
> note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
> ```
Both freeze and crash is caused since the game expects a proper formatted `gitHash`, which we aren't giving here. So I want to fix the git-lfs issue, but in the mean time I will upstream an `assets` argument, which will point to assets of the game. This will fix the issue, but you'll need to use `fetchgit` (for version detection) *and* `fetchFromGitLab` (to get the assets), which is a dirty workaround.

Thanks for your time :)
