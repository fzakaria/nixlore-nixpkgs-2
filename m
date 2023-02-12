From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv test fail on `aarch64-linux` and `riscv64-linux`
Date: Sun, 12 Feb 2023 02:03:21 +0000
Message-ID: <190807.c1426921177@nixpkgs.nixlore.dev>
In-Reply-To: <190807@nixpkgs.nixlore.dev>
References: <190807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190807#issuecomment-1426921177
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think this is an architecture issue. I am seeing exactly the same issue running
```
nix-build -E 'with import <nixpkgs> { config.replaceStdenv = ({ pkgs }: pkgs.clangStdenv);}; libuv'
```
system info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90, NixOS, 22.11 (Raccoon), 22.11.20230204.8e82401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Last few (relevant) log lines:
```
ok 388 - utf8_decode1_overrun
ok 389 - walk_handles
ok 390 - watcher_cross_stop
ok 391 - we_get_signal
ok 392 - we_get_signal_one_shot
ok 393 - we_get_signals
ok 394 - we_get_signals_mixed
FAIL: test/run-tests
======================================================
1 of 1 test failed
Please report to https://github.com/libuv/libuv/issues
======================================================
```
