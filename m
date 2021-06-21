From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Mon, 21 Jun 2021 16:07:15 +0000
Message-ID: <127678.r688591378@nixpkgs.nixlore.dev>
In-Reply-To: <127678@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678#pullrequestreview-688591378
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks promising, but I can think of (and reproduce) two issues:

1. `separator` and `value` aren't properly quoted and will be expanded by bash.
   This can be reproduced with
```nix
{
  pkgs ? import ./. {},
}:

pkgs.runCommand "test" {
  nativeBuildInputs = [ pkgs.makeWrapper ];
} ''
  makeWrapper ${pkgs.coreutils}/bin/env $out/bin/env_test --prefix-dedup VAR : '$PATH'
''
```
```shell
$ VAR=\$PATH:test result/bin/env_test | grep VAR
VAR=$PATH:$PATH:test
```
2. If the prefixed value is contained within an existing value, it's stripped from that value.
   To reproduce this:
```nix
{
  pkgs ? import ./. {},
}:

pkgs.runCommand "test" {
  nativeBuildInputs = [ pkgs.makeWrapper ];
} ''
  makeWrapper ${pkgs.coreutils}/bin/env $out/bin/env_test --prefix-dedup VAR : abc
''
```
```shell
$ VAR=test:abc:abctest result/bin/env_test | grep VAR
VAR=abc:testtest
```
