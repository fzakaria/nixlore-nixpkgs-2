From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openethereum: linux -> unix, remove systemd from buildInputs
Date: Thu, 01 Oct 2020 02:20:08 +0000
Message-ID: <99212.c701749102@nixpkgs.nixlore.dev>
In-Reply-To: <99212@nixpkgs.nixlore.dev>
References: <99212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99212#issuecomment-701749102
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ openethereum --config dev
2020-10-01 10:17:48  Starting OpenEthereum/v3.0.1-stable-UNKNOWN-UNKNOWN/x86_64-apple-darwin/rustc1.45.2
2020-10-01 10:17:48  Keys path $HOME/Library/Application Support/OpenEthereum/keys/DevelopmentChain
2020-10-01 10:17:48  DB path $HOME/Library/Application Support/OpenEthereum/chains/DevelopmentChain/db/1484bce8c021f2ca
2020-10-01 10:17:48  State DB configuration: fast
2020-10-01 10:17:48  Operating mode: active
[1]    78841 segmentation fault  openethereum --config dev
```
It crashes currently.
```
$ lldb ~/.nix-profile/bin/openethereum
(lldb) target create "$HOME.nix-profile/bin/openethereum"
Current executable set to '$HOME/.nix-profile/bin/openethereum' (x86_64).
(lldb) r --config dev
...
2020-10-01 10:22:06  State DB configuration: fast
2020-10-01 10:22:06  Operating mode: active
Process 79047 stopped
* thread #4, name = 'fetch', stop reason = EXC_BAD_INSTRUCTION (code=EXC_I386_INVOP, subcode=0x0)
    frame #0: 0x00000001027837e1 CoreFoundation`CFRetain + 17
CoreFoundation`CFRetain:
->  0x1027837e1 <+17>: ud2
    0x1027837e3 <+19>: nopw   %cs:(%rax,%rax)

CoreFoundation`_CFRuntimeInitStaticInstance:
    0x1027837f0 <+0>:  cmpq   $0x400, %rsi              ; imm = 0x400
    0x1027837f7 <+7>:  jae    0x10278384f               ; <+95>
Target 0: (openethereum) stopped.
(lldb) bt
* thread #4, name = 'fetch', stop reason = EXC_BAD_INSTRUCTION (code=EXC_I386_INVOP, subcode=0x0)
  * frame #0: 0x00000001027837e1 CoreFoundation`CFRetain + 17
    frame #1: 0x0000000100873397 openethereum`hyper_rustls::connector::HttpsConnector$LT$hyper..client..connect..http..HttpConnector$GT$::new::hcace5d678ab16591 + 3639
    frame #2: 0x00000001007ee481 openethereum`std::sys_common::backtrace::__rust_begin_short_backtrace::ha37b8d5cd24e31f4 + 513
    frame #3: 0x00000001007c37e4 openethereum`core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h4e7b97a4d3d23cf9 + 132
    frame #4: 0x000000010136c75d openethereum`std::sys::unix::thread::Thread::new::thread_start::hb19f90d9143f3795 + 45
    frame #5: 0x00007fff6ab95109 libsystem_pthread.dylib`_pthread_start + 148
    frame #6: 0x00007fff6ab90b8b libsystem_pthread.dylib`thread_start + 15
```
