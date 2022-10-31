From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 16:13:41 +0000
Message-ID: <198738.c1297332050@nixpkgs.nixlore.dev>
In-Reply-To: <198738@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#issuecomment-1297332050
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: override bintools correctly, can build more packages now:

```
$ nix build -L ".#pkgsCrosstoolNg.powernv.which"
$ file result/bin/which
result/bin/which: ELF 64-bit LSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/0l80pdx0xbxxnh02g0hm3v5z9dzn171l-crosstool-ng-toolchain-powerpc64le-unknown-linux-gnu/lib/ld64.so.2, for GNU/Linux 5.2.17, not stripped
```

The dynamic linker is linked to the crosstool-ng toolchain by the cc wrapper. The path does not exists, however, and needs to be fixed.

UPDATE: fixed:

```
$ nix build -L ".#pkgsCrosstoolNg.powernv.which"
$ file result/bin/which
result/bin/which: ELF 64-bit LSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /lib64/ld64.so.2, for GNU/Linux 5.2.17, not stripped
```

UPDATE: now it no longer uses example platforms, but config names for crosstool-ng under `pkgsCrosstoolNg`:

```
$ nix build -L ".#pkgsCrosstoolNg.powerpc64le-unknown-linux-gnu.hello"
```
