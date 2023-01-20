From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Fri, 20 Jan 2023 22:40:21 +0000
Message-ID: <209371.c1399036608@nixpkgs.nixlore.dev>
In-Reply-To: <209371@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#issuecomment-1399036608
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turning `gzip` into a wrapper from binary seems to have broken out bootstrap tool building and preparation:

```
$ nix build --no-link -f pkgs/stdenv/linux/make-bootstrap-tools.nix bootstrapTools
error: builder for '/nix/store/xc1k9q7abdnb94aq4f00z9nkp4davgpb-bootstrap-tools.drv' failed with exit code 1;
       last 10 log lines:
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/cpp
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/diff
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/diff3
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/find
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/g++
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/gawk
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/gcc
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/grep
       > patching /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/gzip
       > patchelf: not an ELF executable
       For full logs, run 'nix log /nix/store/xc1k9q7abdnb94aq4f00z9nkp4davgpb-bootstrap-tools.drv'.

$ cat /nix/store/148vp7d5msdns595mb8jdklbnh44pgnk-bootstrap-tools/bin/gzip
#! /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bash-5.2-p15/bin/bash -e
exec -a "$0" "/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gzip-1.12/bin/.gzip-wrapped"  ${GZIP_NO_TIMESTAMPS:+-n} "$@"
```

Can you have a look? Perhaps best would be to use binary `gzip` as is in `bootstrapTools`.
