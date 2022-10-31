From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 14:29:12 +0000
Message-ID: <198738.c1297176246@nixpkgs.nixlore.dev>
In-Reply-To: <198738@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#issuecomment-1297176246
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stdenv with crosstool-ng seems working initially:

```shell
$ nix-build -E 'with (import ./. {}); pkgsCross.powernv.hello.override { stdenv = pkgsCross.powernv.crosstoolNgStdenvs.powerpc64le-unknown-linux-gnu; }'
$ file result/bin/hello
result/bin/hello: ELF 64-bit LSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /lib64/ld64.so.2, for GNU/Linux 5.2.17, with debug_info, not stripped
```

The one with pkgsCross only:

```shell
$ nix-build -E 'with (import ./. {}); pkgsCross.powernv.hello'
$ file result/bin/hello
result/bin/hello: ELF 64-bit LSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/p9ia7wgnrj746a27bsw2w3311vbz8qqh-glibc-powerpc64le-unknown-linux-gnu-2.35-163/lib/ld64.so.2, for GNU/Linux 2.6.32, not stripped
```

You can see that the path to ld.so is different: the binary produced by pkgsCross needs to run with nix installed (otherwise the path to ld.so is missing), while the crosstool-ng version does not.
