From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: make pkgsMusl a no-op
Date: Tue, 19 May 2026 03:03:50 +0000
Message-ID: <136549.c4484047396@nixpkgs.nixlore.dev>
In-Reply-To: <136549@nixpkgs.nixlore.dev>
References: <136549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136549#issuecomment-4484047396
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this does fix the stdenv.*Platform.isStatic checks.

Before:
```console
$ nix eval .#pkgsMusl.stdenv.hostPlatform.isStatic
false

$ nix eval .#pkgsStatic.stdenv.hostPlatform.isStatic
true

$ nix eval .#pkgsMusl.pkgsStatic.stdenv.hostPlatform.isStatic
true

$ nix eval .#pkgsStatic.pkgsMusl.stdenv.hostPlatform.isStatic
false
```
After:
```console
$ nix eval .#pkgsMusl.stdenv.hostPlatform.isStatic
false

$ nix eval .#pkgsStatic.stdenv.hostPlatform.isStatic
true

$ nix eval .#pkgsMusl.pkgsStatic.stdenv.hostPlatform.isStatic
true

$ nix eval .#pkgsStatic.pkgsMusl.stdenv.hostPlatform.isStatic
true
```
Before:
```console
$ nix build .#pkgsStatic.pkgsMusl.hello --no-link --print-out-paths
/nix/store/1f72pgmq4gl7zdw26w0j0qbk0s5d7hhb-hello-x86_64-unknown-linux-musl-2.12.3
```
After:
```console
$ nix build .#pkgsStatic.pkgsMusl.hello --no-link --print-out-paths
/nix/store/bm7psknj0xkk39hpjhybxgqdr070day4-hello-static-x86_64-unknown-linux-musl-2.12.3
```
---

As an entirely separate issue, here for posterity.

EDIT: This is just #114510.

With this PR:
```console
$ nix build .#pkgsMusl.stdenv --print-out-paths --no-link
/nix/store/x9frkfym24j659kspy2gn36qna94zkb5-stdenv-linux

$ nix build .#pkgsStatic.stdenv --print-out-paths --no-link
/nix/store/c7drwqw9zszn1bi298m09q6grjr0dfsc-stdenv-linux

$ nix build .#pkgsStatic.pkgsMusl.stdenv --print-out-paths --no-link
/nix/store/c7drwqw9zszn1bi298m09q6grjr0dfsc-stdenv-linux
```
and
```console
$ nix build .#pkgsMusl.pkgsStatic.stdenv --print-out-paths --no-link
```
fails with
```console
collect2: fatal error: cannot find 'ld'
compilation terminated.
make: *** [Makefile:162: lib/libc.so] Error 1
make: *** Waiting for unfinished jobs....
x86_64-unknown-linux-musl-ranlib lib/libc.a
```
(full log at https://gist.githubusercontent.com/ConnorBaker/b15dc47b06bea12839e1e9dc7704d504/raw/ba640190feeeeb8fefb8baa9c0814791c695d7bc/0vfz2xyw870yi128ygygvf1j4qhgc3qg-musl-static-x86_64-unknown-linux-musl-1.2.5.drv.log).

On master (e1b33bad56e11bd26297e0669b3eab1665dd059f),
```console
$ nix build .#pkgsMusl.stdenv --print-out-paths --no-link
/nix/store/x9frkfym24j659kspy2gn36qna94zkb5-stdenv-linux

$ nix build .#pkgsStatic.stdenv --print-out-paths --no-link
/nix/store/c7drwqw9zszn1bi298m09q6grjr0dfsc-stdenv-linux

$ nix build .#pkgsStatic.pkgsMusl.stdenv --print-out-paths --no-link
/nix/store/6g7r1521030k6pfyh1x2y96ijbb612wy-stdenv-linux
```
and
```console
$ nix build .#pkgsMusl.pkgsStatic.stdenv --print-out-paths --no-link
```
fails with the same error (and same derivation):
```console
collect2: fatal error: cannot find 'ld'
compilation terminated.
make: *** [Makefile:162: lib/libc.so] Error 1
make: *** Waiting for unfinished jobs....
x86_64-unknown-linux-musl-ranlib lib/libc.a
```
So that's a pre-existing issue.
