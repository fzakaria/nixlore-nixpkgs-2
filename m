From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: remove `machine` syntax sugar
Date: Sun, 03 Apr 2022 18:23:47 +0000
Message-ID: <165035.c1086922545@nixpkgs.nixlore.dev>
In-Reply-To: <165035@nixpkgs.nixlore.dev>
References: <165035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165035#issuecomment-1086922545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also broke `nixosTests.hibernate` and prevents eval of trunk-combined.
```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.tests.hibernate.x86_64-linux: does not exist
 at /nix/store/vsq20sgsgsp0cs3w37wbg81vlm9k5967-hydra-perl-deps/lib/perl5/site_perl/5.34.0/Catalyst/Model/DBIC/[Schema.pm](http://schema.pm/) line 526
```
```
❯ nom-build -A nixosTests.hibernate
error: The option `machine' does not exist. Definition values:
       - In `/home/hexa/git/nixos/master/nixos/lib/build-vms.nix': <function, args: {config, lib, pkgs}>
(use '--show-trace' to show detailed location information)
```
