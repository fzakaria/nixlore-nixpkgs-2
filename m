From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Sun, 17 Jul 2022 22:39:47 +0000
Message-ID: <181802.c1186620561@nixpkgs.nixlore.dev>
In-Reply-To: <181802@nixpkgs.nixlore.dev>
References: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186620561
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed it's an instance of https://github.com/NixOS/nixpkgs/issues/113977 :

```
$ nix log -f pkgs/stdenv/linux/make-bootstrap-tools-cross.nix powerpc64le.bootGCC | fgrep __stack_chk_fail
checking __stack_chk_fail in target C library... no
checking __stack_chk_fail in target C library... no
```

Looking at why that check fails.
