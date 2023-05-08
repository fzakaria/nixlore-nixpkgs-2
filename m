From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.25.2 -> 1.26.0
Date: Mon, 08 May 2023 07:33:29 +0000
Message-ID: <228197.c1537893393@nixpkgs.nixlore.dev>
In-Reply-To: <228197@nixpkgs.nixlore.dev>
References: <228197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228197#issuecomment-1537893393
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's [test failures](https://github.com/NixOS/nixpkgs/pull/228197/checks?check_run_id=13041561811). If you try compiling on your system, it will give the message shown there, and then you can run `nix log /nix/store/ai48cwkhvxiggnw4kdxxn527iqj1klxv-rustup-1.26.0.drv` to get the full log. The log shows `error: could not download file from 'https://static.rust-lang.org/rustup/release-stable.toml' to '/build/rustup-updateovMAsb/release-stable.toml': failed to make network request: error sending request for url (...`.

You can probably just add a patch to exclude the failing update tests. They're not going to work due to the sandbox, and the update functionality won't be used anyway. There's also `suite::cli_ui::rustup_init_ui_doc_text_tests`, which fails with `thread 'suite::cli_ui::rustup_init_ui_doc_text_tests' panicked at '1 of 2 tests failed', /build/cargo-vendor-dir/trycmd-0.14.13/src/runner.rs:93:17`, which doesn't help us. Looking at the [source](https://github.com/rust-lang/rustup/tree/1.26.0/tests/suite/cli_ui.rs#L20), it looks like it's testing the [help output](https://github.com/rust-lang/rustup/tree/1.26.0/tests/suite/cli-ui/rustup-init) of a script called `rustup-init`, which can be used to install rustup. It sounds like that test can also be removed.
