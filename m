From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onagre
Date: Thu, 11 May 2023 01:26:14 +0000
Message-ID: <230604.c1543043490@nixpkgs.nixlore.dev>
In-Reply-To: <230604@nixpkgs.nixlore.dev>
References: <230604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230604#issuecomment-1543043490
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha, I follow where you're going.
Oddly enough, I was not able to replicate that `db` error and I used the code here https://github.com/NixOS/nixpkgs/issues/230604#issuecomment-1537669632

This was the new error:
```console
[user@system:~]$ RUST_BACKTRACE=full ./result/bin/onagre
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/app/subscriptions/pop_launcher.rs:78:14
stack backtrace:
   0:     0x56330694291c - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h1792633461806265
   1:     0x5633065f2fae - core::fmt::write::h86858dfe747be413
   2:     0x563306957dd4 - std::io::Write::write_fmt::h74e0842d6f1ebf1a
   3:     0x5633069426ef - std::sys_common::backtrace::print::h18201883e81727b4
   4:     0x5633069581af - std::panicking::default_hook::{{closure}}::he7684422edfb8e5d
   5:     0x563306958de1 - std::panicking::rust_panic_with_hook::hb89fb9ee5a2c564f
   6:     0x563306942c84 - std::panicking::begin_panic_handler::{{closure}}::hc641e1ce95f25c1f
   7:     0x563306942be6 - std::sys_common::backtrace::__rust_end_short_backtrace::h6a9bb70d00ab18d8
   8:     0x563306958681 - rust_begin_unwind
   9:     0x5633063e5a52 - core::panicking::panic_fmt::h71a20a5609c5aabf
  10:     0x5633063e5ee2 - core::result::unwrap_failed::h44ca259f10509f8c
  11:     0x56330653df89 - <onagre::app::subscriptions::pop_launcher::PopLauncherSubscription as iced_futures::subscription::Recipe<H,I>>::stream::h7fcf580e3fe90633
  12:     0x56330644c42a - <iced_futures::subscription::Map<H,E,A,B> as iced_futures::subscription::Recipe<H,E>>::stream::hc87b7105e53f04c9
  13:     0x56330644dbb3 - iced_futures::runtime::Runtime<Hasher,Event,Executor,Sender,Message>::track::h18aa28765cefc295
  14:     0x563306544b2e - onagre::app::run::h0bc5a1f1348a8441
  15:     0x5633065743ca - onagre::main::h7b9e2de1c5bfe731
  16:     0x563306471203 - std::sys_common::backtrace::__rust_begin_short_backtrace::h6298e3476a961586
  17:     0x56330657db60 - main
  18:     0x7f121bbb6ace - __libc_start_call_main
  19:     0x7f121bbb6b89 - __libc_start_main@@GLIBC_2.34
  20:     0x5633064262b5 - _start
  21:                0x0 - <unknown>

```
I checked the relevant line from source
```rust
fn stream(self: Box<Self>, _: BoxStream<I>) -> BoxStream<Self::Output> {
    debug!("Starting `pop-launcher` subscription");
    let child = Command::new("pop-launcher")
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())         
        .spawn()
        .unwrap();
```
So `pop-launcher` is not in the PATH.

So I added `makeWrapper` to the `nativeBuildInputs` and `pop-launcher` to a `postFixup`:
```nix
postFixup = ''
  wrapProgram "$out/bin/${pname}" \
    --prefix PATH : "${lib.makeBinPath [ pop-launcher ]}"
'';
```
Compiling and running it again:
```console
[user@system:~]$ RUST_BACKTRACE=full ./result/bin/onagre
Failed to parse theme:
Failed to open config file
Failing back to default theme
Error: GraphicsAdapterNotFound
```
I'm assuming this must be the same Vulkan library problem mentioned here: https://github.com/iced-rs/iced/issues/677
