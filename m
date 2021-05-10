From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.6.7 -> 2.7.3
Date: Mon, 10 May 2021 11:39:53 +0000
Message-ID: <120058.c836590907@nixpkgs.nixlore.dev>
In-Reply-To: <120058@nixpkgs.nixlore.dev>
References: <120058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120058#issuecomment-836590907
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something in the cc-wrapper for clang. 

```
configure:8254: checking whether LDFLAGS is valid
configure:8274: clang -o conftest -g -O2    conftest.c  >&5
ld: warning: directory not found for option '-L/nix/store/qi9244lsyk081f00sa2na21qz77xqfnc-clang-7.1.0/lib'
configure:8274: $? = 0
configure: failed program was:
[snipped]
configure:8280: result: no
configure:8282: error: something wrong with LDFLAGS=""
```

Which comes from `cc-ldflags`.

```
$ cd /nix/store/gq4rn1jh66cww2n566znrfmgm182qkvw-clang-wrapper-7.1.0/nix-support
$ grep -e /nix/store/qi9244lsyk081f00sa2na21qz77xqfnc-clang-7.1.0/lib -r .
./cc-cflags:-target x86_64-apple-darwin  -B/nix/store/qi9244lsyk081f00sa2na21qz77xqfnc-clang-7.1.0/lib -arch x86_64 -resource-dir=/nix/store/gq4rn1jh66cww2n566znrfmgm182qkvw-clang-wrapper-7.1.0/resource-root
./cc-ldflags: -L/nix/store/qi9244lsyk081f00sa2na21qz77xqfnc-clang-7.1.0/lib  -L/nix/store/d51irgw2cb1md3yn5xx7snikm8m1zz3f-libc++-7.1.0/lib
```

Which I think comes from https://github.com/nixos/nixpkgs/blob/f4d69ad1f211b18f93d3b39d20d9d3c5a5b5fb71/pkgs/build-support/cc-wrapper/default.nix#L392-L393

Probably related to #111487. cc @Ericson2314

Perhaps something odd with `getLib`?

```
nix-repl> toString stdenv.cc.cc.lib
"/nix/store/qliqicaaqsaqlism5qq4la4wkrbnw3rl-clang-7.1.0-lib"

nix-repl> toString (lib.getLib stdenv.cc.cc)
"/nix/store/qi9244lsyk081f00sa2na21qz77xqfnc-clang-7.1.0"
```
