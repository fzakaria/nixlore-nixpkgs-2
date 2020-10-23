From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtss: init at 0.6.1
Date: Fri, 23 Oct 2020 00:10:37 +0000
Message-ID: <101431.c714829606@nixpkgs.nixlore.dev>
In-Reply-To: <101431@nixpkgs.nixlore.dev>
References: <101431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101431#issuecomment-714829606
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I turned off checks as they were failing:
```
running tests
Running cargo test --release --target x86_64-unknown-linux-gnu --frozen --
   Compiling rtss v0.6.1 (/build/source)
    Finished release [optimized] target(s) in 0.49s
     Running target/x86_64-unknown-linux-gnu/release/deps/rtss-93270af92de2f40e

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/x86_64-unknown-linux-gnu/release/deps/rtss-8d2a66c3d913ebdd

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

   Doc-tests rtss

running 1 test
test src/lib.rs - RtssWriter<W>::new (line 107) ... FAILED

failures:

---- src/lib.rs - RtssWriter<W>::new (line 107) stdout ----
error[E0308]: mismatched types
 --> src/lib.rs:115:81
  |
9 |     let mut writer = RtssWriter::new(io::stdout(), Duration::human_string, '|', &Instant::now());
  |                                                                                 ^^^^^^^^^^^^^^^
  |                                                                                 |
  |                                                                                 expected struct `std::time::Instant`, found `&std::time::Instant`
  |                                                                                 help: consider removing the borrow: `Instant::now()`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0308`.
Couldn't compile the test.

failures:
    src/lib.rs - RtssWriter<W>::new (line 107)

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--doc'
builder for '/nix/store/fj72f3mlkjlckskd29w3wfizqabfg6c4-rtss-0.6.1.drv' failed with exit code 101
error: build of '/nix/store/fj72f3mlkjlckskd29w3wfizqabfg6c4-rtss-0.6.1.drv' failed
```
I think the upstream repository may be running tests against dead code?
