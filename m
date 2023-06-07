From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Browserpass native binary doesn't work
Date: Wed, 07 Jun 2023 10:38:19 +0000
Message-ID: <236074.c1580478424@nixpkgs.nixlore.dev>
In-Reply-To: <236074@nixpkgs.nixlore.dev>
References: <236074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236074#issuecomment-1580478424
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have the issue on `master` (unstable) using Chromium and home manager:
```
Error: Error: Native host has exited.

/nix/store/dnpx8d8d3yayd3ly05cw0dfp50djnz2h-browserpass-3.1.0/bin/browserpass: line 9: /nix/store/dnpx8d8d3yayd3ly05cw0dfp50djnz2h-browserpass-3.1.0/bin/.browserpass-wrapped: cannot execute: required file not found
```
Using the package from `22.11` fixes back the issue:
```nix
{
  nixpkgs.overlays = [
    (final: previous: {
      browserpass = (import <nixos-22.11> { }).browserpass;
    })
  ];
}
```
```
$ uname --all
Linux soywod 6.1.31 #1-NixOS SMP PREEMPT_DYNAMIC Tue May 30 13:03:33 UTC 2023 x86_64 GNU/Linux
```
```
$ sudo nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixos https://nixos.org/channels/nixos-unstable
nixos-22.11 https://nixos.org/channels/nixos-22.11
```
