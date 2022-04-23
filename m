From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: switch to python3
Date: Sat, 23 Apr 2022 13:49:59 +0000
Message-ID: <169684.c1107475247@nixpkgs.nixlore.dev>
In-Reply-To: <169684@nixpkgs.nixlore.dev>
References: <169684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169684#issuecomment-1107475247
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot! So we can rest assured that this is not caused by this PR here? In https://hydra.nixos.org/build/174137098 it still worked, so it probably broke on some other commit in between.

Correct. I don’t think this PR is responsible for the breakage. I suspect `erlang` and `elixir` should probably be in `depsBuildBuild`, but I’d want someone who understands the finer points of dependencies better than I to confirm.

The segfault appears to be a problem with the Erlang derivation running under Rosetta 2.

Native x86_64 iMac:
```
$ uname -a
Darwin iMac 21.4.0 Darwin Kernel Version 21.4.0: Fri Mar 18 00:45:05 PDT 2022; root:xnu-8020.101.4~15/RELEASE_X86_64 x86_64 i386 iMac18,3 Darwin
$ nix shell github:NixOS/nixpkgs#erlang -c erl -eval 'erlang:display(erlang:system_info(system_architecture)), halt().'  -noshell
"x86_64-apple-darwin17.7.0"
```

Native aarch64 MBP (without and with Rosetta 2):
```
$ uname -a
Darwin natalia 21.4.0 Darwin Kernel Version 21.4.0: Fri Mar 18 00:46:32 PDT 2022; root:xnu-8020.101.4~15/RELEASE_ARM64_T6000 arm64 arm64 MacBookPro18,2 Darwin
$ nix shell github:NixOS/nixpkgs#erlang -c erl -eval 'erlang:display(erlang:system_info(system_architecture)), halt().'  -noshell
"aarch64-apple-darwin21.3.0"
$ nix shell --system x86_64-darwin github:NixOS/nixpkgs#erlang -c erl -eval 'erlang:display(erlang:system_info(system_architecture)), halt().'  -noshell
fish: Job 1, 'nix shell --system x86_64-darwi…' terminated by signal SIGSEGV (Address boundary error)
```
