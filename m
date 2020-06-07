From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 12.1.0 -> 12.1.1
Date: Sun, 07 Jun 2020 02:53:23 +0000
Message-ID: <89172.c640148625@nixpkgs.nixlore.dev>
In-Reply-To: <89172@nixpkgs.nixlore.dev>
References: <89172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89172#issuecomment-640148625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing on aarch64
```
failures:

---- misc::compressed_brotli stdout ----
thread 'misc::compressed_brotli' panicked at '

==========
command failed but expected success!

command: "/build/source/target/debug/deps/../rg" "--path-separator" "/" "-z" "Sherlock" "sherlock.br"

cwd: /build/ripgrep-tests/compressed_brotli/103

dir list: ["/build/ripgrep-tests/compressed_brotli/103", "/build/ripgrep-tests/compressed_brotli/103/sherlock.br"]

status: exit code: 2

stdout:

stderr: sherlock.br: <stderr is empty>


==========
', tests/util.rs:406:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- misc::compressed_lz4 stdout ----
thread 'misc::compressed_lz4' panicked at '

==========
command failed but expected success!

command: "/build/source/target/debug/deps/../rg" "--path-separator" "/" "-z" "Sherlock" "sherlock.lz4"

cwd: /build/ripgrep-tests/compressed_lz4/107

dir list: ["/build/ripgrep-tests/compressed_lz4/107", "/build/ripgrep-tests/compressed_lz4/107/sherlock.lz4"]

status: exit code: 2

stdout:

stderr: sherlock.lz4: <stderr is empty>


==========
', tests/util.rs:406:13

---- misc::compressed_zstd stdout ----
thread 'misc::compressed_zstd' panicked at '

==========
command failed but expected success!

command: "/build/source/target/debug/deps/../rg" "--path-separator" "/" "-z" "Sherlock" "sherlock.zst"

cwd: /build/ripgrep-tests/compressed_zstd/111

dir list: ["/build/ripgrep-tests/compressed_zstd/111", "/build/ripgrep-tests/compressed_zstd/111/sherlock.zst"]

status: exit code: 2

stdout:

stderr: sherlock.zst: <stderr is empty>


==========
', tests/util.rs:406:13


failures:
    misc::compressed_brotli
    misc::compressed_lz4
    misc::compressed_zstd

test result: FAILED. 252 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out
```
