From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Mon, 27 Sep 2021 20:32:17 +0000
Message-ID: <124157.c928251130@nixpkgs.nixlore.dev>
In-Reply-To: <124157@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#issuecomment-928251130
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh... although it _might_ (?) just be a hydra failure because it builds for me locally...

It consistently fails to build on my machine:
```
$ nix build nixpkgs#libredirect
error: builder for '/nix/store/m9hds9m5hyky38c10qy5zhvbni0azyxp-libredirect-0.drv' failed with exit code 134;
       last 10 log lines:
       > install: creating directory '/nix/store/s60rhw9d7kmzwn35l8hmdk5sllcyabv7-libredirect-0'
       > install: creating directory '/nix/store/s60rhw9d7kmzwn35l8hmdk5sllcyabv7-libredirect-0/lib'
       > 'libredirect.dylib' -> '/nix/store/s60rhw9d7kmzwn35l8hmdk5sllcyabv7-libredirect-0/lib/libredirect.dylib'
       > post-installation fixup
       > patching script interpreter paths in /nix/store/s60rhw9d7kmzwn35l8hmdk5sllcyabv7-libredirect-0
       > patching script interpreter paths in /nix/store/fdcbhajjqqpxckpj8vr48kb8sgp77qwc-libredirect-0-hook
       > running install tests
       > Assertion failed: (testfp != NULL), function main, file test.c, line 51.
       > Assertion failed: (system(SUBTEST) == 0), function test_subprocess, file test.c, line 41.
       > /nix/store/9mlkdg49j77i55v27jdl7kwcza5vvimk-stdenv-darwin/setup: line 1349: 90715 Abort trap: 6           NIX_REDIRECTS="/foo/bar/test=/nix/store/hf0xvn40qp9w14bf7cdkxvwsqa8c49q6-coreutils-8.32/bin/true" ./test
       For full logs, run 'nix log /nix/store/m9hds9m5hyky38c10qy5zhvbni0azyxp-libredirect-0.drv'.
$ nix shell nixpkgs#nix-info -c nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixpkgs-21.11pre318361.a3a23d9599b"`
 - nixpkgs: `/nix/store/1y8fdj2a951by77n3vfpi6jyhmj2fvyg-source`
```
