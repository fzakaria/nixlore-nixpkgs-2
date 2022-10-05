From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonk: init at 0.3.2
Date: Wed, 05 Oct 2022 20:18:18 +0000
Message-ID: <194560.c1268926289@nixpkgs.nixlore.dev>
In-Reply-To: <194560@nixpkgs.nixlore.dev>
References: <194560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194560#issuecomment-1268926289
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194560` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bonk

It builds and works if you pass a path to a file... But panics if there are no arguments, which is really weird. Must be related to [this](https://github.com/elliot40404/bonk/issues/5).
```
[azahi@melian:~/.cache/nixpkgs-review/pr-194560]$ RUST_BACKTRACE=full ./results/bonk/bin/bonk
thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', src/main.rs:27:28
stack backtrace:
   0:     0x5609d12211ce - <unknown>
   1:     0x5609d12087ae - <unknown>
   2:     0x5609d122ab20 - <unknown>
   3:     0x5609d122d69c - <unknown>
   4:     0x5609d122de39 - <unknown>
   5:     0x5609d1221e0b - <unknown>
   6:     0x5609d1221da6 - <unknown>
   7:     0x5609d122d822 - <unknown>
   8:     0x5609d1201382 - <unknown>
   9:     0x5609d120145c - <unknown>
  10:     0x5609d1203977 - <unknown>
  11:     0x5609d120296c - <unknown>
  12:     0x5609d1203f9d - <unknown>
  13:     0x7f7a20e2924e - __libc_start_call_main
  14:     0x7f7a20e29309 - __libc_start_main@@GLIBC_2.34
  15:     0x5609d12028a5 - <unknown>
  16:                0x0 - <unknown>
Aborted (core dumped)

[azahi@melian:~/.cache/nixpkgs-review/pr-194560]$ echo $?
134
```
