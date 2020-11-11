From: "pl-semiotics" <pl-semiotics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 11 Nov 2020 17:52:22 +0000
Message-ID: <102503.c725568441@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-725568441
X-GitHub-Login: pl-semiotics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> root@reMarkable:~# file hello_new
> hello_new: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/3s2x09bbl1xss1lcx7a6dbw69zmip3gx-glibc-2.32-armv7l-unknown-linux-gnueabihf/lib/ld-linux-armhf.so.3, for GNU/Linux 2.6.32, not stripped
> ```
That would be your first problem. You must override the dynamic linker used by the CC wrapper to match the one present on the device.  For comparison, this is how I do it with the proprietary toolchain: https://github.com/pl-semiotics/nix-remarkable/blob/master/rM/toolchain-pkgs.nix#L38 . I think since this is intended for inclusion in Nixpkgs the most reasonable thing to do would likely be to extend this if tree: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/bintools-wrapper/default.nix#L52 .
