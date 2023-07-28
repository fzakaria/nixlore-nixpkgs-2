From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix nounset issues
Date: Fri, 28 Jul 2023 17:42:07 +0000
Message-ID: <245909.rc1277907363@nixpkgs.nixlore.dev>
In-Reply-To: <245909.patch.1db1e3c46750@nixpkgs.nixlore.dev>
References: <245909@nixpkgs.nixlore.dev> <245909.patch.1db1e3c46750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245909#discussion_r1277907363
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh

`stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.bash`
errors with

```
bash> separating debug info from /nix/store/bs8x6nmcmvpjl5yb1fdn5r21s6nvzdag-bash-5.2-p15/bin/bash (build ID e4af9590ace0593550c6e4e0b89637791d34ee21)
bash> /nix/store/22y3il65vigclb1384qjad50wybh1vsw-separate-debug-info.sh: line 43: OBJCOPY: unbound variable
bash> rmdir: failed to remove directory '/nix/store': Permission denied
```

`stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.bash.stdenv.cc.bintools` doesn't contain objcopy
```
$ \ls repl-result-out/bin
ar  as	ld  nm	objdump  ranlib  readelf  strip
```

https://github.com/NixOS/nixpkgs/blob/5150e29817fac10811f1084549209af9de5ef762/pkgs/stdenv/linux/make-bootstrap-tools.nix#L174-L177


The `for` line has been unchanged since at least 2009
