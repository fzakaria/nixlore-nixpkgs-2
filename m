From: "wash2" <wash2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: (Pop!_OS) COSMIC Epoch Desktop Environment
Date: Sun, 12 Nov 2023 18:08:48 +0000
Message-ID: <199563.c1807199754@nixpkgs.nixlore.dev>
In-Reply-To: <199563@nixpkgs.nixlore.dev>
References: <199563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199563#issuecomment-1807199754
X-GitHub-Login: wash2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, forgot to execute it with sudo, but If I do that, I get the following Error: 2023-11-12T16:18:56.898673Z ERROR panic: thread 'main' panicked at 'called Result::unwrap()on anErr value: RuntimeDirNotSet': src/main.rs:96 0: <backtrace::capture::Backtrace as core::default::Default>::default 1: log_panics::Config::install_panic_hook::{{closure}} 2: std::panicking::rust_panic_with_hook 3: std::panicking::begin_panic_handler::{{closure}} 4: std::sys_common::backtrace::__rust_end_short_backtrace 5: rust_begin_unwind 6: core::panicking::panic_fmt 7: core::result::unwrap_failed 8: cosmic_comp::main 9: std::sys_common::backtrace::__rust_begin_short_backtrace 10: main 11: __libc_start_call_main 12: __libc_start_main_impl 13: _start

Maybe try setting `XDG_RUNTIME_DIR`. That is where cosmic-comp is going to put the wayland-1 socket for clients to connect.
