From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.16.0 -> 1.17.1
Date: Tue, 04 May 2021 16:37:13 +0000
Message-ID: <121705.c832081404@nixpkgs.nixlore.dev>
In-Reply-To: <121705@nixpkgs.nixlore.dev>
References: <121705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121705#issuecomment-832081404
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@dione:/etc/nixos/nixpkgs]# uname -m
aarch64

[root@dione:/etc/nixos/nixpkgs]# nix-build -A esphome
error: i686 Linux package set can only be used with the x86 family.
(use '--show-trace' to show detailed location information)
```

Fails to build on aarch64, investigating.

This happens due to platformio. @makefu 

```
[root@dione:/etc/nixos/nixpkgs]# nix-build -A platformio --show-trace
error: while evaluating the attribute 'buildCommand' of the derivation 'platformio' at /etc/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'text' of the derivation 'platformio-init' at /etc/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildCommand' of the derivation 'platformio-fhs' at /etc/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'passAsFile' of the derivation 'platformio-usr-target' at /etc/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'passAsFile' at /etc/nixos/nixpkgs/pkgs/build-support/buildenv/default.nix:77:5:
while evaluating the attribute 'buildCommand' of the derivation 'glibc-multi-2.32-40' at /etc/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11:
i686 Linux package set can only be used with the x86 family.
```
