From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 11 Nov 2020 17:41:12 +0000
Message-ID: <102503.c725562913@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-725562913
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the PR isn't ready pleas mark it WIP, so I know what I'm reviewing.

Ok, when would the PR be considered ready? It currently cross-compiles many packages.

> I would like to get to the bottom of this, as having from-source builds is much more maintainable. Perhaps you can paste some errors you get? Or, if there error is very vague, try comparing the readelf output of the final binary or something?

I have some executables I cross-compiled from various setups; `hello` was cross-compiled using the cross toolchain based on the company's GCC and linker, `hello_new` was compiled using the from-source version of the cross toolchain, and `hello_new_static` was cross-compiled statically via `nix-build . -A pkgs.pkgsCross.remarkable1.pkgsStatic.hello`. The only binaries that run correctly on the tablet are `hello` and `hello_new_static`


```
root@reMarkable:~# file hello_new
hello_new: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/3s2x09bbl1xss1lcx7a6dbw69zmip3gx-glibc-2.32-armv7l-unknown-linux-gnueabihf/lib/ld-linux-armhf.so.3, for GNU/Linux 2.6.32, not stripped
root@reMarkable:~# ./hello_new
-sh: ./hello_new: No such file or directory
root@reMarkable:~# file hello
.hello: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-armhf.so.3, for GNU/Linux 3.2.0, BuildID[sha1]=c213556b777ae8e1fb8f644a343a65cc0a83b2e7, not stripped
root@reMarkable:~# file hello_new_static
hello_new_static: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), statically linked, not stripped
```
