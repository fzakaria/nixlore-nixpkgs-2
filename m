From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.1.0 -> 5.0.1
Date: Sun, 31 Jul 2022 18:49:26 +0000
Message-ID: <183607.c1200478934@nixpkgs.nixlore.dev>
In-Reply-To: <183607@nixpkgs.nixlore.dev>
References: <183607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183607#issuecomment-1200478934
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error log from nixpkgs-review:
```
error: builder for '/nix/store/icb4qiiylbvy0gqm4f0xmmkbhzvka79m-czkawka-5.0.0.drv' failed with exit code 101;
       last 10 log lines:
       > Fontconfig error: No writable cache directories
       > test help_functions::test::test_pixbuf_from_dynamic_image ... ok
       > Fontconfig error: No writable cache directories
       > thread '<unnamed>' panicked at 'Tests failed to initialize gtk: BoolError { message: "Failed to initialize GTK", filename: "/build/czkawka-5.0.0-vendor.tar.gz/gtk4/src/rt.rs", function: "gtk4::rt", line: 145 }', /build/czkawka-5.0.0-vendor.tar.gz/gtk4/src/lib.rs:88:27
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > fatal runtime error: failed to initiate panic, error 5
       > error: test failed, to rerun pass '-p czkawka_gui --bin czkawka_gui'
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/czkawka_gui-1c63697691bf750a --test-threads=12` (signal: 6, SIGABRT: process abort signal)
       For full logs, run 'nix log /nix/store/icb4qiiylbvy0gqm4f0xmmkbhzvka79m-czkawka-5.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/9lzsr8ya0vad2m6fvjawlf0dbnjmni6g-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/183607

1 package failed to build:
czkawka
```
There seems to be an issue with initializing GTK4.
